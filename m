From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Thu, 18 Jul 2024 22:19:27 +0000
Message-ID: <328272.rc1683564319@nixpkgs.nixlore.dev>
In-Reply-To: <328272.patch.d0dd8b9ff24d@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.patch.d0dd8b9ff24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1683564319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
> @@ -1,1032 +1,11 @@
> [...]
> +  derive,
> +}:
> +let
> +  derive2 = derive { biocVersion = "3.19"; };
> +in
> +lib.mapAttrs (k: v: derive2 (v // { depends = lib.map (name: self.${name}) v.depends; })) (
> +  lib.importJSON ./bioc-annotation-packages.json
> +)

This is non-trivial, but one gotcha with doing it via JSON is that special care needs to be taken to avoid parsing it multiple times in a single evaluation. We can do this using a combination of Nix's import-value cache (which does eval caching from `import`ed files to their Nix values), and a thunk (defined in the `let in`). This is also how `pkgs/by-name` is [only read once](https://github.com/NixOS/nixpkgs/blob/cfa5366588c940ab6ee3bee399b337175545c664/pkgs/top-level/stage.nix#L11-L17), and if you want to learn more, I made [a Nix Hour](https://www.youtube.com/watch?v=WzCHnM_vsMk&list=PLyzwHTVJlRc8yjlx4VR4LU5A5O44og9in&index=43&t=1099s) about this topic :smiley: 

```suggestion
let
  # This value gets reused even if this file is imported multiple times,
  # thanks to Nix's import-value cache.
  generated = lib.importJSON ./bioc-annotation-packages.json;
in
{
  self,
  lib,
  derive,
}:
let
  derive2 = derive { biocVersion = "3.19"; };
in
lib.mapAttrs (k: v: derive2 (v // { depends = lib.map (name: self.${name}) v.depends; })) generated
```

---

While this doesn't actually matter unless the file is called multiple times in a single evaluation, it's hard to know in general, but you could also test that:

```suggestion
{
  self,
  lib,
  derive,
}:
let
  derive2 = derive { biocVersion = "3.19"; };
in
lib.mapAttrs (k: v: derive2 (v // { depends = lib.map (name: self.${name}) v.depends; })) (
  builtins.trace "bioc-annotation-packages.json parsed!"
  (lib.importJSON ./bioc-annotation-packages.json)
)
```

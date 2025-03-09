From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.9.1 -> 0.10.1
Date: Sun, 09 Mar 2025 13:38:56 +0000
Message-ID: <388231.rc1986326336@nixpkgs.nixlore.dev>
In-Reply-To: <388231.patch.a9acc5f22b28@nixpkgs.nixlore.dev>
References: <388231@nixpkgs.nixlore.dev> <388231.patch.a9acc5f22b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388231#discussion_r1986326336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -4,18 +4,18 @@
> [...]
>    nix-update-script,
>    buildNpmPackage,
> -  fetchpatch,
> +  go_1_24,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule.override { go = go_1_24; } rec {

```suggestion
buildGo124Module rec {
```
Or is there some reason to prefer the override solution?

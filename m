From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Sat, 17 Feb 2024 09:39:31 +0000
Message-ID: <289322.rc1493287466@nixpkgs.nixlore.dev>
In-Reply-To: <289322.rc1492946389@nixpkgs.nixlore.dev>
References: <289322@nixpkgs.nixlore.dev> <289322.rc1492946389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289322#discussion_r1493287466
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figurine/package.nix b/pkgs/by-name/fi/figurine/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +let
> +  version = "1.3.0";
> +in
> +buildGoModule rec {
> +  pname = "figurine";
> +  inherit version;

I am afraid I don't quite understand what you mean by "only defined in one place".
Might just be me not having English as first language.

So the review suggestion in question is:
```nix
buildGoModule rec {
  pname = "figurine";
  version = "1.3.0";
```

instead of
```nix
let
  version = "1.3.0";
in
buildGoModule rec {
  pname = "figurine";
  inherit version;
```

1. They do the same. Replacing one variant with another is a No-OP.
1. Having `let in` coupled with `rec` and then using `inherit version` for `version` and only `version` is a weird indirection that simply isn't needed.
1. The `rec` keyword and language feature is used by `src.rev` further down below in `ldflags` anyway.
1. `rec` is way more common across packages that use `buildGoModule` in nixpkgs.
1. There is more or less an unwritten guideline in nixpkgs, where lines and values that change with each update (here: `version`, `src.hash` and `vendorHash`) should stay as close together as possible.

Just to be extra sure: Do you know what the `rec` language feature does?
https://nixos.org/manual/nix/stable/language/constructs#recursive-sets

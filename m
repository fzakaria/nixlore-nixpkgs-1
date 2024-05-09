From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Thu, 09 May 2024 10:09:28 +0000
Message-ID: <309064.rc1595249685@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.d9a096606cf6@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.d9a096606cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1595249685
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

This is a bit weird. Is there an IFD limitation to use this:

```nix
patches = [
  ${duckstation.src}/scripts/shaderc-changes.patch
];
```

? I was also thinking, since you promote the `pkgs/by-name` usage, how about putting these details inside the expression, inside the `let` `in`? Then you could leave `all-packages.nix` completely.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vkd3d-proton: update and adopt
Date: Tue, 18 Jun 2024 09:01:47 +0000
Message-ID: <319877.rc1644106632@nixpkgs.nixlore.dev>
In-Reply-To: <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev> <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877#discussion_r1644106632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -32,10 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    shortRev = builtins.substring 0 8 finalAttrs.src.rev;
> -    realVersion = "v2.8-302-g${shortRev}";
> +    # these are both embedded in the output files; they are obtained via
> +    # git describe --always --exclude='*' --abbrev=15 --dirty=0
> +    # git describe --always --tags --dirty=+
> +    rev = "105b5b77c9a34fd336b5c604e3c7a6cc48f39c3a";
> +    shortRev = lib.substring 0 8 rev;
> +    realVersion = finalAttrs.src.rev;

```suggestion
```
we might as well use this directly below

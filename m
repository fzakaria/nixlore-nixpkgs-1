From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vkd3d-proton: update and adopt
Date: Tue, 18 Jun 2024 08:56:03 +0000
Message-ID: <319877.rc1644098377@nixpkgs.nixlore.dev>
In-Reply-To: <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev> <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877#discussion_r1644098377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -1,41 +1,54 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  prePatch = let
> +    # these are both embedded in the output files
> +    # git describe --tags
> +    shortRev = builtins.substring 0 8 finalAttrs.src.rev;
> +    realVersion = "v2.8-302-g${shortRev}";

Maybe we should compare this version to src.rev and fail the build if it is no longer partly matching.

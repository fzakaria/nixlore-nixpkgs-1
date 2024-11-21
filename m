From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfsprogs: 0-unstable-2024-09-27 -> 0.2.0
Date: Thu, 21 Nov 2024 09:30:51 +0000
Message-ID: <354191.rc1851675442@nixpkgs.nixlore.dev>
In-Reply-To: <354191.patch.7b77b4ab6cf7@nixpkgs.nixlore.dev>
References: <354191@nixpkgs.nixlore.dev> <354191.patch.7b77b4ab6cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354191#discussion_r1851675442
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apfsprogs/package.nix b/pkgs/by-name/ap/apfsprogs/package.nix
> @@ -1,29 +1,32 @@
> [...]
> -      apfs-snap/Makefile apfsck/Makefile mkapfs/Makefile apfs-label/Makefile \
> -      --replace-fail \
> -        '$(shell git describe --always HEAD | tail -c 9)' \
> -        '${shortRev}'
> -  '';
> +  postPatch =
> +    let
> +      shortRev = builtins.substring 0 9 finalAttrs.src.rev;

This no longer makes sense, the src.rev is a tag.

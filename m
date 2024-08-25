From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix rclone cmount option
Date: Sun, 25 Aug 2024 21:29:15 +0000
Message-ID: <337243.rc1730433876@nixpkgs.nixlore.dev>
In-Reply-To: <337243.patch.441ce8889ff4@nixpkgs.nixlore.dev>
References: <337243@nixpkgs.nixlore.dev> <337243.patch.441ce8889ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337243#discussion_r1730433876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -50,8 +50,8 @@ buildGoModule rec {
>        # as the setuid wrapper is required as non-root on NixOS.
>        ''
>        wrapProgram $out/bin/rclone \
> -        --suffix PATH : "${lib.makeBinPath [ fuse3 ] }" \
> -        --prefix LD_LIBRARY_PATH : "${fuse3}/lib"
> +        --suffix PATH : "${lib.makeBinPath [ fuse2 ] }" \
> +        --prefix LD_LIBRARY_PATH : "${fuse2}/lib"

This doesn't work, see https://github.com/NixOS/nixpkgs/issues/291268

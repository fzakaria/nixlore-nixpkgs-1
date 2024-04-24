From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Wed, 24 Apr 2024 11:41:55 +0000
Message-ID: <304761.rc1577743645@nixpkgs.nixlore.dev>
In-Reply-To: <304761.rc1576636665@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.rc1576636665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1577743645
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -65,20 +57,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  # FIXME: Try enabling this once the default linux kernel is at least 6.7
> +  doCheck = false; # needs bcachefs module loaded on builder
>  
>    preCheck = lib.optionalString (!fuseSupport) ''
>      rm tests/test_fuse.py
>    '';
> +  checkPhase = "./target/release/bcachefs version";

Oh, I thought I would add a step to checkPhase not override it. While `bcachefs --version` is not an extensive check, it could show if there is a fatal runtime error due to missing libraries/packages.

I'll revert this so default checkPhase is used, if enabled that is.

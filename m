From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] cudnn: Fix referring to deprecated alias
Date: Mon, 02 Sep 2024 13:54:16 +0000
Message-ID: <335400.rc1740960319@nixpkgs.nixlore.dev>
In-Reply-To: <335400.rc1725257984@nixpkgs.nixlore.dev>
References: <335400@nixpkgs.nixlore.dev> <335400.rc1725257984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335400#discussion_r1740960319
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -127,6 +127,8 @@ let
>              inherit pname;
>              redistName = pname;
>              inherit (shims) redistribRelease featureRelease;
> +            # get `autoAddDriverRunpath` from pkgs instead of cudaPackages' alias to avoid warning
> +            inherit (final.callPackage ({ pkgs }: pkgs) { }) autoAddDriverRunpath;

I just copied it from https://github.com/NixOS/nixpkgs/commit/ae5074ef871e2c249b2421272d7959d59c8a5e6d

@wrvsrx Can you explain why you did it this way in that commit?

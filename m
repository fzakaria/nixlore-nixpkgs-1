From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] cudnn: Fix referring to deprecated alias
Date: Mon, 02 Sep 2024 14:10:09 +0000
Message-ID: <335400.rc1740979669@nixpkgs.nixlore.dev>
In-Reply-To: <335400.rc1725257984@nixpkgs.nixlore.dev>
References: <335400@nixpkgs.nixlore.dev> <335400.rc1725257984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335400#discussion_r1740979669
X-GitHub-Login: wrvsrx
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

Because this file doesn't get `pkgs` from outside, so I get `pkgs` via `callPackage`

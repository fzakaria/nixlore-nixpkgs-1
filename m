From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] cudnn: Fix referring to deprecated alias
Date: Wed, 21 Aug 2024 15:09:31 +0000
Message-ID: <335400.rc1725257984@nixpkgs.nixlore.dev>
In-Reply-To: <335400.patch.98f654ed611f@nixpkgs.nixlore.dev>
References: <335400@nixpkgs.nixlore.dev> <335400.patch.98f654ed611f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335400#discussion_r1725257984
X-GitHub-Login: SomeoneSerge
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

Why such an indirect way to refer to `pkgs.autoAddDriverRunpath`?

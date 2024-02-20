From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.accelerate: make cudatoolkit usage conditional
Date: Tue, 20 Feb 2024 00:12:25 +0000
Message-ID: <290059.rc1495101290@nixpkgs.nixlore.dev>
In-Reply-To: <290059.patch.1e23fb977325@nixpkgs.nixlore.dev>
References: <290059@nixpkgs.nixlore.dev> <290059.patch.1e23fb977325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290059#discussion_r1495101290
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -51,7 +52,7 @@ buildPythonPackage rec {
>    preCheck = ''
>      export HOME=$(mktemp -d)
>      export PATH=$out/bin:$PATH
> -  '' + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform cudatoolkit) ''
> +  '' + lib.optionalString (config.cudaSupport && lib.meta.availableOn stdenv.hostPlatform cudatoolkit) ''

Seems like `meta.availableOn stdenv.hostPlatform cudatoolkit ...` shouldn't be needed any longer since it's not `accelerate`'s job to check whether cuda is available on a platform whenever cudaSupport is enabled, right? Or am I missing the intent behind use of `hostPlatform` here?

@samuela

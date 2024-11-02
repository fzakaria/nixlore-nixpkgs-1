From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sat, 02 Nov 2024 23:54:44 +0000
Message-ID: <352976.rc1826874850@nixpkgs.nixlore.dev>
In-Reply-To: <352976.rc1826637037@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev> <352976.rc1826637037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1826874850
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -54,7 +54,7 @@ buildPythonPackage rec {
>      msgpack
>    ];
>  
> -  pytestFlagsArray = [ "$out/${python.sitePackages}/numcodecs" ];
> +  preCheck = "cd $out";

Then, I agree that `cd` would be a short-term solution to push this work forward.

Still, for packages that didn't have `cd` in `preCheck` before this change, it seems better to use `pushd` so that we could `popd` afterward in `postCheck`.

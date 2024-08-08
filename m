From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python312Packages.homf:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 08 Aug 2024 14:53:53 +0000
Message-ID: <333211.rc1709690353@nixpkgs.nixlore.dev>
In-Reply-To: <333211.rc1709445380@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev> <333211.rc1709445380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211#discussion_r1709690353
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
> @@ -39,6 +44,9 @@ buildPythonPackage rec {
>    # nativeCheckInputs = [ pytestCheckHook ];
>    # pytestFlagsArray = [ "-m 'not network'" ];
>  
> +  # (Ab)using `callPackage` as a fix-point operator, so tests can use the `homf` drv
> +  passthru.tests = callPackage ./tests.nix { };

> That's of no use since a FOD won't be re-run if the version of homf changes. Please remove.

It will, due to the use of `testers.invalidateFetcherByDrvHash`; see the comment on `run`.

PS: Furthermore, I had already checked that, by reverting the update of `homf` and seeing that the tests ran with the previous version (and a different drv name)

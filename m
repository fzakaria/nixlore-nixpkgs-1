From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python312Packages.homf:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 08 Aug 2024 13:04:18 +0000
Message-ID: <333211.rc1709454119@nixpkgs.nixlore.dev>
In-Reply-To: <333211.rc1709445380@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev> <333211.rc1709445380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211#discussion_r1709454119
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

They run `homf` in an FOD so it has network access, and check the output's hash.

`homf` is a tool for downloading release artefacts, and the tests fetch `homf` 1.1.1's own artefacts:
```
❯ ls -Al $(nix-build -A python3.pkgs.homf.tests)
/nix/store/jw2njlbzcfxgd55bvwds6gsdwpzk9h4a-homf-github-duckinator-homf-salted-qdlw6zjcwh82:
.r--r--r-- 158k root  1 janv.  1970 homf.pyz

/nix/store/yxbvf6bhjwi6sjx8y4jm0jp6xv0qwk1y-homf-pypi-homf-salted-79anq8n0xyii:
.r--r--r-- 8,2k root  1 janv.  1970 homf-1.1.1-py3-none-any.whl
.r--r--r-- 9,5k root  1 janv.  1970 homf-1.1.1.tar.gz
```

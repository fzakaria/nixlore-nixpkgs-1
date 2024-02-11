From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_liquidctl:_fix_test_for_pillow_=E2=89=A5_10.2.0?=
Date: Sun, 11 Feb 2024 19:04:01 +0000
Message-ID: <288085.rc1485646946@nixpkgs.nixlore.dev>
In-Reply-To: <288085.patch.0aa480f30ac1@nixpkgs.nixlore.dev>
References: <288085@nixpkgs.nixlore.dev> <288085.patch.0aa480f30ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288085#discussion_r1485646946
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
> @@ -31,6 +32,13 @@ buildPythonPackage rec {
>      hash = "sha256-LU8rQmXrEIoOBTTFotGvMeHqksYGrtNo2YSl2l2e/UI=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/liquidctl/liquidctl/commit/c50afa4e610bd2e268e85c347e2644794c817a78.diff";

```suggestion
      name = "tests-pillow-10.2.0-compat.patch";
      url = "https://github.com/liquidctl/liquidctl/commit/c50afa4e610bd2e268e85c347e2644794c817a78.diff";
```

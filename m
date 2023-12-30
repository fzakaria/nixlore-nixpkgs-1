From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: Disable tests on i686
Date: Sat, 30 Dec 2023 00:40:49 +0000
Message-ID: <277306.rc1438449368@nixpkgs.nixlore.dev>
In-Reply-To: <277306.patch.97b257a150f6@nixpkgs.nixlore.dev>
References: <277306@nixpkgs.nixlore.dev> <277306.patch.97b257a150f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277306#discussion_r1438449368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -114,16 +114,21 @@ in buildPythonPackage {
> [...]
> -    "test_dst4_definition_ortho"
> -    "test_load_mat4_le"
> -    "hyp2f1_test_case47"
> -    "hyp2f1_test_case3"
> -    "test_uint64_max"
> -  ];
> +  disabledTests =
> +    (lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

```suggestion
  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
```
no need to do other formatting here to make the history harder to backtrack

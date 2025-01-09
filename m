From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-prctl: Fix build failure
Date: Thu, 09 Jan 2025 23:08:26 +0000
Message-ID: <372437.rc1909570465@nixpkgs.nixlore.dev>
In-Reply-To: <372437.patch.6e820d5632c6@nixpkgs.nixlore.dev>
References: <372437@nixpkgs.nixlore.dev> <372437.patch.6e820d5632c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372437#discussion_r1909570465
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
> @@ -18,7 +19,14 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    distutils
> +    pytestCheckHook
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace test_prctl.py --replace 'sys.version[0:3]' '"cpython-%d%d" % (sys.version_info.major, sys.version_info.minor)'

```suggestion
    substituteInPlace test_prctl.py \
      --replace-fail \
        'sys.version[0:3]' \
        '"cpython-%d%d" % (sys.version_info.major, sys.version_info.minor)'
```
Please use `--replace-fail` for this patch to not fail silently.

(I personally prefer to split those across multiple lines but this is up to you).

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 01:53:27 +0000
Message-ID: <405745.rc2082757301@nixpkgs.nixlore.dev>
In-Reply-To: <405745.patch.37e34f052485@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev> <405745.patch.37e34f052485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#discussion_r2082757301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -314,7 +315,7 @@ let
>            unzip
>          ]
>          ++ optionals (format' == "setuptools") [
> -          setuptoolsBuildHook
> +          (lib.warn "${name} uses the deprecated setuptools format. Remove `format` and configure `pyproject = true` and `build-system` instead." setuptoolsBuildHook)

```suggestion
          (lib.warn "${name} uses the deprecated setuptools format. Remove `format` and configure `pyproject = true` and `build-system = [ setuptools ]` instead." setuptoolsBuildHook)
```
in case you want to avoid people having to look into the manual

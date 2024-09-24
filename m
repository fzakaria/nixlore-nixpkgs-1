From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python312Packages.pytest-django:_drop_xdist_aga?= =?utf-8?q?in_due_to_too_many_rac=E2=80=A6?=
Date: Tue, 24 Sep 2024 11:11:56 +0000
Message-ID: <336569.rc1773134953@nixpkgs.nixlore.dev>
In-Reply-To: <336569.patch.8d1481b0fcf5@nixpkgs.nixlore.dev>
References: <336569@nixpkgs.nixlore.dev> <336569.patch.8d1481b0fcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336569#discussion_r1773134953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-django/default.nix b/pkgs/development/python-modules/pytest-django/default.nix
> @@ -31,7 +30,6 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      django-configurations
> -    pytest-xdist
>      pytestCheckHook

```suggestion
    # pytest-xdist cannot be added as it causes race conditions in many tests
    pytestCheckHook
```

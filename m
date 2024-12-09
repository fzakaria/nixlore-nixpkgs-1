From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Mon, 09 Dec 2024 18:16:43 +0000
Message-ID: <345554.rc1876467894@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795188207@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795188207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1876467894
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/tests.nix b/pkgs/by-name/un/unblob/tests.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dontBuild = true;
> +  dontInstall = true;
> +
> +  nativeCheckInputs =
> +    with python3.pkgs;
> +    [
> +      pytestCheckHook
> +      pytest-cov

It won't work:
```
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/conftest.py:6: in <module>
       >     from unblob.testing import (  # noqa: F401 (module imported but unused)
       > unblob/testing.py:7: in <module>
       >     from pytest_cov.embed import cleanup_on_sigterm
       > E   ModuleNotFoundError: No module named 'pytest_cov.embed'
```

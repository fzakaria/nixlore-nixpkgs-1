From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urlmatch: init at 1.0.0
Date: Sat, 01 Mar 2025 20:36:31 +0000
Message-ID: <384439.rc1976487690@nixpkgs.nixlore.dev>
In-Reply-To: <384439.rc1976485605@nixpkgs.nixlore.dev>
References: <384439@nixpkgs.nixlore.dev> <384439.rc1976485605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384439#discussion_r1976487690
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlmatch/default.nix b/pkgs/development/python-modules/urlmatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "urlmatch" ];
> +

```
last 25 log lines:
       >
       > ==================================== ERRORS ====================================
       > ___________________ ERROR collecting tests/urlmatch_test.py ____________________
       > ImportError while importing test module '/private/tmp/nix-build-python3.12-urlmatch-1.0.0.drv-0/source/tests/urlmatch_test.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/lib/python3.12/importlib/__init__.py:90: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/urlmatch_test.py:8: in <module>
       >     from urlmatch import urlmatch, BadMatchPattern
       > E   ImportError: cannot import name 'BadMatchPattern' from 'urlmatch' (/private/tmp/nix-build-python3.12-urlmatch-1.0.0.drv-0/source/urlmatch/__init__.py)
       > =============================== warnings summary ===============================
       > urlmatch/urlmatch.py:45
       >   /private/tmp/nix-build-python3.12-urlmatch-1.0.0.drv-0/source/urlmatch/urlmatch.py:45: SyntaxWarning: invalid escape sequence '\/'
       >     safe_characters = "[^\/:.]"
       >
       > urlmatch/urlmatch.py:46
       >   /private/tmp/nix-build-python3.12-urlmatch-1.0.0.drv-0/source/urlmatch/urlmatch.py:46: SyntaxWarning: invalid escape sequence '\:'
       >     pattern_regex += "(?:{safe}+(?:\:{safe}+)?@)?".format(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/urlmatch_test.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ========================= 2 warnings, 1 error in 0.07s =========================
```

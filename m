From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-defaults: init at 0.2.9
Date: Tue, 22 Apr 2025 22:01:04 +0000
Message-ID: <399279.rc2054950280@nixpkgs.nixlore.dev>
In-Reply-To: <399279.rc2054944626@nixpkgs.nixlore.dev>
References: <399279@nixpkgs.nixlore.dev> <399279.rc2054944626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399279#discussion_r2054950280
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-defaults/default.nix b/pkgs/development/python-modules/colcon-defaults/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytest-repeat
> +    pytest-rerunfailures
> +  ];
> +
> +  disabledTestPaths = [
> +    # colcon packages are badly formatted. Therefore flake8 will fails and prevents the build
> +    "test/test_flake8.py"
> +    #scspell doesn't exist in `nmixpkgs` right now

Let's see If I've can fix this:
```sh
this derivation will be built:
  /nix/store/y1iywcynrahycl1i9z65pwpcipbm6nyy-python3.13-colcon-defaults-0.2.9.drv
building '/nix/store/y1iywcynrahycl1i9z65pwpcipbm6nyy-python3.13-colcon-defaults-0.2.9.drv'...
error: builder for '/nix/store/y1iywcynrahycl1i9z65pwpcipbm6nyy-python3.13-colcon-defaults-0.2.9.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/hwiy6rzbp1ifwj24qfss9vs3mlap19pa-python3.13-scspell-2.3/lib/python3.13/site-packages/scspell/__init__.py:704: in find_dict_file
       >     verify_user_data_dir()
       > /nix/store/hwiy6rzbp1ifwj24qfss9vs3mlap19pa-python3.13-scspell-2.3/lib/python3.13/site-packages/scspell/__init__.py:621: in verify_user_data_dir
       >     os.makedirs(USER_DATA_DIR)
       > <frozen os>:217: in makedirs
       >     ???
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > name = '/homeless-shelter', mode = 511, exist_ok = False
       >
       > >   ???
       > E   PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
       >
       > <frozen os>:227: PermissionError
       > ----------------------------- Captured stdout call -----------------------------
       > Spell checking: /build/source/colcon_defaults/__init__.py
       > Spell checking: /build/source/colcon_defaults/argument_parser/__init__.py
       > Spell checking: /build/source/colcon_defaults/argument_parser/defaults.py
       > Spell checking: /build/source/setup.py
       > Spell checking: /build/source/test/test_copyright_license.py
       > Spell checking: /build/source/test/test_flake8.py
       > Spell checking: /build/source/test/test_spell_check.py
       > =========================== short test summary info ============================
       > FAILED test/test_spell_check.py::test_spell_check - PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
       > ========================= 1 failed, 3 passed in 0.10s ==========================
       For full logs, run:
         nix log /nix/store/y1iywcynrahycl1i9z65pwpcipbm6nyy-python3.13-colcon-defaults-0.2.9.drv
```

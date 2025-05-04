From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-tap:_3.3_=E2=86=92_3.5?=
Date: Sun, 04 May 2025 19:22:06 +0000
Message-ID: <402722.rc2072691980@nixpkgs.nixlore.dev>
In-Reply-To: <402722.rc2072612003@nixpkgs.nixlore.dev>
References: <402722@nixpkgs.nixlore.dev> <402722.rc2072612003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402722#discussion_r2072691980
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-tap/default.nix b/pkgs/development/python-modules/pytest-tap/default.nix
> @@ -10,29 +11,26 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "R0RSdKTyJYGq+x0+ut4pJEywTGNgGp/ps36ZaH5dyY4=";
> +    hash = "sha256-IuVtH1hrynbFDmz7IZ6vef9bAwl8L1eqR9WYQVL6CCA=";
>    };
>  
> +  build-system = [ hatchling ];
> +
>    buildInputs = [ pytest ];

Huh, or isn't it?
```
~> nix-shell -p 'python3.withPackages (ps: [ps.tappy])'
fetching path input 'path:/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source'

[nix-shell:~]$ python3
Python 3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20250322] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import tap.py
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'tap.py'
>>> 
```

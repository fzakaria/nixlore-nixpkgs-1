From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at 1.24.1
Date: Mon, 30 Sep 2024 13:06:33 +0000
Message-ID: <343967.rc1781097686@nixpkgs.nixlore.dev>
In-Reply-To: <343967.rc1780984416@nixpkgs.nixlore.dev>
References: <343967@nixpkgs.nixlore.dev> <343967.rc1780984416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343967#discussion_r1781097686
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pythonImportsCheck = [
> +    "harlequin"
> +    "harlequin_duckdb"
> +    "harlequin_sqlite"
> +    "harlequin_vscode"
> +  ];
> +
> +  meta = {

Thank you. I added it, but surprisingly, I'm encountering issues.
```
took 4s ➜  nix-build -A harlequin.tests.version                     
this derivation will be built:
  /nix/store/slcc8v51d4cwli39sssv1riryqhfxl3m-harlequin-1.24.0-test-version.drv
building '/nix/store/slcc8v51d4cwli39sssv1riryqhfxl3m-harlequin-1.24.0-test-version.drv'...
harlequin --version returned a non-zero exit code.
Harlequin could not load the installed plug-in named google.cloud.

No module named 'google.cloud'
Traceback (most recent call last):
  File "{{storeDir}}/bin/.harlequin-wrapped", line 9, in <module>
    sys.exit(harlequin())
             ^^^^^^^^^^^
  File "{{storeDir}}/lib/python3.12/site-packages/harlequin/cli.py", line 413, in harlequin
    cli = build_cli()
          ^^^^^^^^^^^
  File "{{storeDir}}/lib/python3.12/site-packages/harlequin/cli.py", line 153, in build_cli
    adapters = load_adapter_plugins()
               ^^^^^^^^^^^^^^^^^^^^^^
  File "{{storeDir}}/lib/python3.12/site-packages/harlequin/plugins.py", line 17, in load_adapter_plugins
    return _load_plugins(group="harlequin.adapter")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "{{storeDir}}/lib/python3.12/site-packages/harlequin/plugins.py", line 62, in _load_plugins
    return plugins
           ^^^^^^^
UnboundLocalError: cannot access local variable 'plugins' where it is not associated with a value
```
This is strange as if I just `nix-build -A harlequin` and try to use it with `harlequin -a bigquery` it works perfectly fine. :thinking:

What am I missing?

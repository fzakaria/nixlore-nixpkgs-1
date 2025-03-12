From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 17:38:28 +0000
Message-ID: <382551.rc1991992640@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991904053@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991904053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1991992640
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-textual-snapshot/default.nix b/pkgs/development/python-modules/pytest-textual-snapshot/default.nix
> @@ -45,11 +52,15 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "pytest_textual_snapshot" ];
>  
> -  meta = with lib; {
> +  postInstall = ''
> +    cp -r resources $out/${python.sitePackages}/

Thanks for working on this @GaetanLepage! To reproduce the snapshot test failure, revert 50cedbb8bf59 and build memray.
Currently there's a new error:
```console
memray>   File "/nix/store/bzyzzxnqaqn587pfd82yaiwafcxvhkw0-python3.12-pytest-textual-snapshot-1.1.0/lib/python3.12/site-packages/pytest_textual_snapshot.py", line 348, in save_svg_diffs                        
memray>     '/nix/store/bzyzzxnqaqn587pfd82yaiwafcxvhkw0-python3.12-pytest-textual-snapshot-1.1.0/share' / "resources" / "snapshot_report_template.jinja2"                                                        
memray>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~                                                                                            
memray> TypeError: unsupported operand type(s) for /: 'str' and 'str'    
```

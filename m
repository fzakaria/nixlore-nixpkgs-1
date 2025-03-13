From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Thu, 13 Mar 2025 05:49:38 +0000
Message-ID: <382551.rc1992830697@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991904053@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991904053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1992830697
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

Still not quite there yet, new error:
```console
memray>   File "/nix/store/wycqnb8yi35mklclv1l0ysib344wxkhb-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103, in _multicall
memray>     res = hook_impl.function(*args)
memray>           ^^^^^^^^^^^^^^^^^^^^^^^^^
memray>   File "/nix/store/2s7znxasywjkpmmhjbc5c0dv270fqrdk-python3.12-pytest-textual-sn
apshot-1.1.0/lib/python3.12/site-packages/pytest_textual_snapshot.py", line 291, in pyte
st_sessionfinish
memray>     save_svg_diffs(diffs, session, num_snapshots_passing)
memray>   File "/nix/store/2s7znxasywjkpmmhjbc5c0dv270fqrdk-python3.12-pytest-textual-sn
apshot-1.1.0/lib/python3.12/site-packages/pytest_textual_snapshot.py", line 355, in save
_svg_diffs
memray>     template = Template(snapshot_template_path.read_text())
memray>                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                        
memray> AttributeError: 'str' object has no attribute 'read_text'
```

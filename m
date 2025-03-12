From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 17:16:11 +0000
Message-ID: <382551.rc1991953861@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991904053@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991904053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1991953861
X-GitHub-Login: GaetanLepage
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

I agree, this is really bad, but I think that it's the only choice. (Maybe we could patch).
Basically, the script looks for `../resources/snapshot_report_template.jinja2`.
See: https://github.com/Textualize/pytest-textual-snapshot/blob/a561f7f5440dd7d75442d9a88c337fa0ca404ec1/pytest_textual_snapshot.py#L348

And, as `pytest-textual-snapshot` is not really a package but a single-script, it ends up as:
```
lib/python3.12/site-packages/pytest_textual_snapshot.py
```
So, the _correct_ path for the `resources` folder is...
```
lib/python3.12/site-packages/resources/snapshot_report_template.jinja2
```
Maybe we should patch it and put it as a standalone derivation.

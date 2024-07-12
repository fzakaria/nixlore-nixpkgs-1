From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser(fix): use pip install
Date: Fri, 12 Jul 2024 16:15:07 +0000
Message-ID: <326464.rc1676160327@nixpkgs.nixlore.dev>
In-Reply-To: <326464.patch.f9f03f7297f8@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev> <326464.patch.f9f03f7297f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464#discussion_r1676160327
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -45,13 +45,15 @@ python3.pkgs.buildPythonApplication {
> [...]
>    nativeBuildInputs = [
>      wrapQtAppsHook asciidoc
>      docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
> -    python3.pkgs.pygments
>    ];
>  
> -  propagatedBuildInputs = with python3.pkgs; ([
> +  dependencies = with python3.pkgs; ([

```suggestion
  dependencies = with python3.pkgs; [
```

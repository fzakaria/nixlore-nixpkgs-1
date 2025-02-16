From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Sun, 16 Feb 2025 18:25:58 +0000
Message-ID: <382551.rc1957385352@nixpkgs.nixlore.dev>
In-Reply-To: <382551.patch.81ce54444e21@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.patch.81ce54444e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1957385352
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-textual-snapshot/default.nix b/pkgs/development/python-modules/pytest-textual-snapshot/default.nix
> @@ -45,6 +46,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "pytest_textual_snapshot" ];
>  
> +  postInstall = ''
> +    cp -r resources $out/${python3.sitePackages}/

Before when snapshot tests fail (for example with `memray`), there was an error that it cannot find `pytest-textual-snapshots/.../resources/...`, no useful info why the tests failed. With this an HTML report gets generated.

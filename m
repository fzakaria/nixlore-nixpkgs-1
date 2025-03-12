From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 17:20:25 +0000
Message-ID: <382551.rc1991960317@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991904053@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991904053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1991960317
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

I'm not sure about the disadvantages of installing that `resources` folder, can you please explain it?

Dependant packages (eg. `memray`) use this package to run snapshot tests, and when those tests fail, this throws some python error instead of showing which tests failed previously. By copying `resources`, failing tests are visible and it also generates an html report of the mismatched snapshots (that can be obtained with `breakpointHook` for example).

This demonstrates the output with this patch (top) and without (bottom):

![Untitled](https://github.com/user-attachments/assets/8ceeaaec-345b-4077-8ecb-65a90dedb061)

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.2.4 -> 6.0.1
Date: Thu, 20 Mar 2025 13:24:24 +0000
Message-ID: <391563.rc2005638675@nixpkgs.nixlore.dev>
In-Reply-To: <391563.rc2005617536@nixpkgs.nixlore.dev>
References: <391563@nixpkgs.nixlore.dev> <391563.rc2005617536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391563#discussion_r2005638675
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
> @@ -20,21 +20,16 @@
> [...]
> -buildPythonApplication rec {
> -  version = "5.2.4";
> +python3Packages.buildPythonApplication rec {
> +  version = "6.0.0";
>    pname = "gramps";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";

I removed it as it is only really useful if it's in the range of python versions provided by nixpkgs (3.9-3.13)

Also, this is not a python package, but a python app: it will only evaluated with the current python3Packages set.

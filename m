From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Thu, 26 Jun 2025 06:35:03 +0000
Message-ID: <420050.rc2168266712@nixpkgs.nixlore.dev>
In-Reply-To: <420050.patch.0c97d620be7b@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev> <420050.patch.0c97d620be7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#discussion_r2168266712
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix
> @@ -64,8 +65,9 @@ python3Packages.buildPythonApplication rec {
>  
>    pythonImportsCheck = [ "nominatim_db" ];
>  
> -  passthru = {
> -    tests.version = testers.testVersion { package = nominatim; };
> +  passthru.tests = {
> +    version = testers.testVersion { package = nominatim; };
> +     inherit (nixosTests) nominatim;

Separate your package and module edits

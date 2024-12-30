From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Mon, 30 Dec 2024 08:15:23 +0000
Message-ID: <354279.rc1899357793@nixpkgs.nixlore.dev>
In-Reply-To: <354279.patch.a1ad26ef9c86@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.patch.a1ad26ef9c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1899357793
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -17,15 +19,19 @@
> [...]
> -  format = "setuptools";
> +  version = "4.25.0";
> +  pyproject = true;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-2cBg7s4+qMrb2G4sMk5yednOzJCNheHIQ3lty4KAg18=";
> +  build-system = [ setuptools ];

This should go after `src`.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Sat, 03 May 2025 12:23:21 +0000
Message-ID: <403529.rc2072385008@nixpkgs.nixlore.dev>
In-Reply-To: <403529.patch.b302633dbabd@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev> <403529.patch.b302633dbabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#discussion_r2072385008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neoteroi-mkdocs/default.nix b/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
> @@ -48,6 +48,9 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "neoteroi.mkdocs" ];
>  
> +  # required for the tests to host a local server
> +  __darwinAllowLocalNetworking = true;
> +

I observed the same failure here, so let's disable the tests for darwin here, too.

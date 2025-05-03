From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Sat, 03 May 2025 12:22:57 +0000
Message-ID: <403529.rc2072384958@nixpkgs.nixlore.dev>
In-Reply-To: <403529.patch.b20d91a4898e@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev> <403529.patch.b20d91a4898e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#discussion_r2072384958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
> @@ -59,6 +59,9 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "openapidocs" ];
>  
> +  # required for the tests to host a local server
> +  __darwinAllowLocalNetworking = true;
> +

I think we should disable the tests on darwin instead, because the hardcoded port and the fact that multiple python versions are always built at the same time, makes this failure quite likely to have.

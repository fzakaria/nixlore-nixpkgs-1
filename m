From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lcov-cobertura: fix missing distutils at runtime
Date: Fri, 18 Oct 2024 23:14:01 +0000
Message-ID: <349333.rc1807086168@nixpkgs.nixlore.dev>
In-Reply-To: <349333.patch.e40493401b13@nixpkgs.nixlore.dev>
References: <349333@nixpkgs.nixlore.dev> <349333.patch.e40493401b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349333#discussion_r1807086168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
> @@ -17,6 +19,9 @@ buildPythonPackage rec {
>      hash = "sha256-xs40e/PuZ/jV0CDNZiYmo1lM8r5yfMY0qg0R+j9/E3Q=";
>    };
>  
> +  build-system = [ setuptools ];
> +  dependencies = [ distutils ];

we could also apply https://github.com/eriwen/lcov-to-cobertura-xml/pull/51

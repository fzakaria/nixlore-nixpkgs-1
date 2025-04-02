From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.collidoscope: cleanup, fix tests in the darwin sandbox
Date: Wed, 02 Apr 2025 21:51:12 +0000
Message-ID: <395476.rc2025652564@nixpkgs.nixlore.dev>
In-Reply-To: <395476.rc2025645636@nixpkgs.nixlore.dev>
References: <395476@nixpkgs.nixlore.dev> <395476.rc2025645636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395476#discussion_r2025652564
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/collidoscope/default.nix b/pkgs/development/python-modules/collidoscope/default.nix
> @@ -37,10 +45,12 @@ buildPythonPackage rec {
>      "-v"
>    ];
>  
> -  meta = with lib; {
> +  __darwinAllowLocalNetworking = true;

Tests were trying to bind ports which is not allowed by default in the darwin sandbox.

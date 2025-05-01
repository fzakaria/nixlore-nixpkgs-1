From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-postrgesql: fix on darwin sandbox
Date: Thu, 01 May 2025 19:58:12 +0000
Message-ID: <393658.rc2070729520@nixpkgs.nixlore.dev>
In-Reply-To: <393658.rc2070722860@nixpkgs.nixlore.dev>
References: <393658@nixpkgs.nixlore.dev> <393658.rc2070722860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393658#discussion_r2070729520
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -65,11 +62,13 @@ buildPythonPackage rec {
>      "pytest_postgresql.executor"
>    ];
>  
> -  meta = with lib; {
> +  __darwinAllowLocalNetworking = true;

Disabling the checkPhase in #403422.

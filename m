From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 21:13:26 +0000
Message-ID: <289865.rc1496517619@nixpkgs.nixlore.dev>
In-Reply-To: <289865.patch.6c923b2bad18@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.patch.6c923b2bad18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496517619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -103,16 +88,23 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
>    pythonImportsCheck = [ "spsdk" ];
>  
>    passthru.tests.version = testers.testVersion { package = spsdk; };
>  
>    meta = with lib; {
> +    broken = versionAtLeast cryptography.version "41.1";

We need a short comment here

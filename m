From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpi4py: fix tests in darwin sandbox
Date: Thu, 17 Apr 2025 14:29:14 +0000
Message-ID: <399454.rc2049088522@nixpkgs.nixlore.dev>
In-Reply-To: <399454.rc2049024897@nixpkgs.nixlore.dev>
References: <399454@nixpkgs.nixlore.dev> <399454.rc2049024897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399454#discussion_r2049088522
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -49,6 +49,8 @@ buildPythonPackage rec {
>      "demo/futures/test_futures.py"
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

My fault, I have sandbox disabled on darwin platform.
enabled sandbox and setting __darwinAllowLocalNetworking = false; will fail the test.

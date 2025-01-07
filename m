From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy{27,310}: 7.3.12 -> 7.3.17
Date: Tue, 07 Jan 2025 12:38:56 +0000
Message-ID: <370527.rc1905395419@nixpkgs.nixlore.dev>
In-Reply-To: <370527.patch.a104720c3e73@nixpkgs.nixlore.dev>
References: <370527@nixpkgs.nixlore.dev> <370527.patch.a104720c3e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370527#discussion_r1905395419
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -139,71 +139,67 @@ in {
> [...]
> +      x86_64-darwin = "sha256-gtRgQhRmyBraSh2Z3y3xuLNTQbOXyF///lGkwwItCDM=";
>      }.${stdenv.system};
>      pythonVersion = "2.7";
>      inherit passthruFun;
>    };
>  
> -  pypy39_prebuilt = callPackage ./pypy/prebuilt.nix {
> +  pypy39_prebuilt = throw "pypy 3.9 has been removed, use pypy 3.10 instead"; # Added 2025-01-03

This seems to have broken the documentation CI workflow?

E.g. https://github.com/NixOS/nixpkgs/actions/runs/12651514173/job/35252259343?pr=371770

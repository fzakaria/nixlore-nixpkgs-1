From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Tue, 19 Nov 2024 03:34:36 +0000
Message-ID: <356882.rc1847591584@nixpkgs.nixlore.dev>
In-Reply-To: <356882.rc1846667745@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.rc1846667745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1847591584
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -137,7 +138,7 @@ python.pkgs.buildPythonApplication rec {
>    pythonImportsCheck = [ "calibreweb" ];
>  
>    passthru = {
> -    tests.calibre-web = nixosTests.calibre-web;
> +    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit (nixosTests) calibre-web; };

It's [somewhat common](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22lib.optionalAttrs+stdenv.hostPlatform.isLinux%22+AND+%22nixosTests%22&type=code) amongst multiplatform packages with nixosTests as package tests. The idea is to prevent attempts to build this test on systems that don't support it when using something like `nix-build -A <pkg>.passthru.tests`

Ofborg does this for example, and it causes evaluation failures on Darwin -- as shown in [this](https://github.com/NixOS/nixpkgs/runs/27433552608) run from the [previous PR](https://github.com/NixOS/nixpkgs/pull/326583) to this package

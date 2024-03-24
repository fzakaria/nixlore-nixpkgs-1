From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 17:21:54 +0000
Message-ID: <298687.rc1536866581@nixpkgs.nixlore.dev>
In-Reply-To: <298687.patch.95eca14cb709@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev> <298687.patch.95eca14cb709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#discussion_r1536866581
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -46,30 +46,14 @@ buildPythonPackage rec {
> [...]
> -    "slither.slither"
> -    "slither.slithir"
> -    "slither.solc_parsing"
> -    "slither.utils"
> -    "slither.visitors"
> -    "slither.vyper_parsing"
> -  ];
> +    HOME="$TEMP" $out/bin/slither --version

That's why we have passthru.tests.

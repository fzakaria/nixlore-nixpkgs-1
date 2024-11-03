From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sun, 03 Nov 2024 18:27:49 +0000
Message-ID: <352976.rc1827038925@nixpkgs.nixlore.dev>
In-Reply-To: <352976.rc1827037506@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev> <352976.rc1827037506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1827038925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -65,11 +65,6 @@ python3.pkgs.buildPythonApplication rec {
>      "conan"
>    ];
>  
> -  pytestFlagsArray = [
> -    "-n"
> -    "$NIX_BUILD_CORES"
> -  ];

This **is** already integrated in:

https://github.com/NixOS/nixpkgs/blob/6fa1961ee3b7ab218497dbfe248e8a14a1130989/pkgs/development/python-modules/pytest-xdist/setup-hook.sh#L1-L5

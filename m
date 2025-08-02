From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xgrammar: add aarch64-darwin support
Date: Sat, 02 Aug 2025 08:39:15 +0000
Message-ID: <424179.rc2249171400@nixpkgs.nixlore.dev>
In-Reply-To: <424179.rc2249166944@nixpkgs.nixlore.dev>
References: <424179@nixpkgs.nixlore.dev> <424179.rc2249166944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424179#discussion_r2249171400
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
> @@ -55,16 +55,15 @@ buildPythonPackage rec {
>      torch
>      transformers
>    ]
> -  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
> -    triton
> -  ];
> +  ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) triton
> +  ++ lib.optional stdenv.hostPlatform.isDarwin mlx-lm;

But it is marked as only supporting aarch64-darwin. Adding it unconditionally here will make it unable to eval on x86_64-darwin

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: hadrian patch fix for fully_static
Date: Tue, 04 Jun 2024 14:06:28 +0000
Message-ID: <317175.rc1626083488@nixpkgs.nixlore.dev>
In-Reply-To: <317175.patch.e526117350f9@nixpkgs.nixlore.dev>
References: <317175@nixpkgs.nixlore.dev> <317175.patch.e526117350f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317175#discussion_r1626083488
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -170,6 +171,11 @@
>             then ./docs-sphinx-7-ghc98.patch
>             else ./docs-sphinx-7.patch )
>          ]
> +        ++ lib.optional (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.8")

Please use `lib.optionals` for consistency with the rest of the logic.

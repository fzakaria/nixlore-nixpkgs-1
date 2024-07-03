From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: fix build with python312
Date: Wed, 03 Jul 2024 18:14:08 +0000
Message-ID: <324362.rc1664581239@nixpkgs.nixlore.dev>
In-Reply-To: <324362.rc1664484126@nixpkgs.nixlore.dev>
References: <324362@nixpkgs.nixlore.dev> <324362.rc1664484126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324362#discussion_r1664581239
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -16,6 +16,8 @@ let
>      buildPackages = buildPackages // { stdenv = ensureCompatibleCC buildPackages; };
>      python = python311;
>    };
> +
> +  python312Patches = callPackage ./python312-v18-patches.nix { };

Some of the Python 3.12 commits were backported and released upstream (see https://github.com/nodejs/node/blob/v18.20.3/doc/changelogs/CHANGELOG_V18.md#commits-3), I’m not really sure whether we should be using Python 3.11 instead of fully backporting other changes required for Python 3.12 🤔

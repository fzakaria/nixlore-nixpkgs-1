From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: fix build with python312
Date: Wed, 03 Jul 2024 18:35:55 +0000
Message-ID: <324362.rc1664601181@nixpkgs.nixlore.dev>
In-Reply-To: <324362.rc1664484126@nixpkgs.nixlore.dev>
References: <324362@nixpkgs.nixlore.dev> <324362.rc1664484126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324362#discussion_r1664601181
X-GitHub-Login: K900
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

We don't want any more rebuilds for this staging-next, in the future we'll want to switch to 3.12.

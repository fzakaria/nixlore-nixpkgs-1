From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Thu, 22 Feb 2024 21:03:02 +0000
Message-ID: <289934.rc1499930899@nixpkgs.nixlore.dev>
In-Reply-To: <289934.rc1499914270@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.rc1499914270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1499930899
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, lib
> +, ...
> +}:
> +let
> +  name = "scrutiny";
> +  version = "0.7.2";
> +
> +  repo = fetchFromGitHub {

This makes things complicated with infinite recursion because we need to state the path for the frontend so I've left it for now?

Edit: Just realised that was self inflicted by declaring the frontend derivation `rec` :man_facepalming:

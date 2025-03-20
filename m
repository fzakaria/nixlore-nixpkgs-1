From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `editline`: Enable building with `ncurses`
Date: Thu, 20 Mar 2025 16:57:09 +0000
Message-ID: <391425.rc2006081892@nixpkgs.nixlore.dev>
In-Reply-To: <391425.patch.477b55586a24@nixpkgs.nixlore.dev>
References: <391425@nixpkgs.nixlore.dev> <391425.patch.477b55586a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391425#discussion_r2006081892
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
> @@ -5,15 +5,21 @@
> [...]
> +  ncurses ? null,
> +
> +  # Enable `termcap` (`ncurses`) support.
> +  enableTermcap ? false,
>  }:
>  
> -stdenv.mkDerivation rec {
> +assert enableTermcap -> ncurses != null;

`lib.assertMsg` give a nicer error

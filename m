From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e16: fix e_gen_menu script for NixOS
Date: Sun, 23 Jun 2024 22:25:42 +0000
Message-ID: <321919.rc1650197485@nixpkgs.nixlore.dev>
In-Reply-To: <321919.rc1650081354@nixpkgs.nixlore.dev>
References: <321919@nixpkgs.nixlore.dev> <321919.rc1650081354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321919#discussion_r1650197485
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/e16/default.nix b/pkgs/applications/window-managers/e16/default.nix
> @@ -51,6 +51,9 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace scripts/e_gen_menu --replace "/usr/local:" "/run/current-system/sw:/usr/local:"
> +    substituteInPlace scripts/e_gen_menu --replace "/usr/bin/python3" "/run/current-system/sw/bin/env python3"

Thank you for the review & suggestion - I've made this change and added `python3` to `buildInputs`.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-qt: move to pkgs/by-name
Date: Sat, 01 Jun 2024 12:53:46 +0000
Message-ID: <316408.rc1623217304@nixpkgs.nixlore.dev>
In-Reply-To: <316408.patch.ad50be19a0e0@nixpkgs.nixlore.dev>
References: <316408@nixpkgs.nixlore.dev> <316408.patch.ad50be19a0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316408#discussion_r1623217304
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
> @@ -16,7 +16,7 @@ mkDerivation rec {
>      "-DENABLE_TESTS=0"  # tests fail because xcb platform plugin is not found
>    ];
>  
> -  buildInputs = [
> +  buildInputs = with libsForQt5; [

Never use `with` this way. Use `libsForQt5.qtXYZ` directly.

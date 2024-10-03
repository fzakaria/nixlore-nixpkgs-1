From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing JOE, the fully functional text editor, on macOS
Date: Thu, 03 Oct 2024 11:23:29 +0000
Message-ID: <346118.rc1786056987@nixpkgs.nixlore.dev>
In-Reply-To: <346118.patch.a3d6777eff51@nixpkgs.nixlore.dev>
References: <346118@nixpkgs.nixlore.dev> <346118.patch.a3d6777eff51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346118#discussion_r1786056987
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joe/package.nix b/pkgs/by-name/jo/joe/package.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1pmr598xxxm9j9dl93kq4dv36zyw0q2dh6d7x07hf134y9hhlnj9";
>    };
>  
> +  patches = lib.optional stdenv.isDarwin [ ./macos-fix.patch ];

the patch should be unconditional.

when possible, send this patch upstream.

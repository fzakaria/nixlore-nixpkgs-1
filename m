From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 28 Sep 2025 19:08:51 +0000
Message-ID: <326374.rc2386278171@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc2385997215@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc2385997215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r2386278171
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -28,29 +27,74 @@
> [...]
> +  pname = "minecraft-launcher";
> +  version = "1.0";
> +
> +  minecraft-launcher = stdenv.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchzip {
> +      url = "https://web.archive.org/web/20240711212151/https://launcher.mojang.com/download/Minecraft.tar.gz";

Yes, that's all fine, I was just commenting about the date. If that launcher is 14 months old there is probably a newer one we should use.

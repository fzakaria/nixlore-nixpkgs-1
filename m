From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 28 Sep 2025 19:06:13 +0000
Message-ID: <326374.rc2386277312@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc2385997215@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc2385997215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r2386277312
X-GitHub-Login: Pandapip1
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

A web.archive.org url is basically mandatory because the reason it was added in the first place was a FOD mismatch.

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neko: 2.3.0 -> 2.4.1, modernize
Date: Mon, 26 May 2025 16:52:10 +0000
Message-ID: <411071.rc2107651812@nixpkgs.nixlore.dev>
In-Reply-To: <411071.patch.50f9eb473b5c@nixpkgs.nixlore.dev>
References: <411071@nixpkgs.nixlore.dev> <411071.patch.50f9eb473b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411071#discussion_r2107651812
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neko/package.nix b/pkgs/by-name/ne/neko/package.nix
> @@ -73,23 +65,25 @@ stdenv.mkDerivation rec {
> [...]
> -      maintainers.marcweber
> -      maintainers.locallycompact
> +    maintainers = with lib.maintainers; [
> +      marcweber
> +      locallycompact
>      ];
> -    platforms = platforms.linux ++ platforms.darwin;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Could add `meta.broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;`

https://github.com/HaxeFoundation/neko/blob/v2-4-1/CMakeLists.txt#L463 (and other uses of neko_exec)
[Failing log](https://paste.fliegendewurst.eu/QEPW6d.log)

LGTM otherwise

From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 10:05:15 +0000
Message-ID: <326770.rc1676800354@nixpkgs.nixlore.dev>
In-Reply-To: <326770.patch.5eefb9fb9ae5@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev> <326770.patch.5eefb9fb9ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#discussion_r1676800354
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-macos/package.nix b/pkgs/by-name/te/telegram-macos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +let
> +  version = "10.15.2-265540";
> +  versionTokens = lib.split "-" version;
> +  versionFirst = lib.head versionTokens;
> +  versionSecond = lib.last versionTokens;
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {

Consider dropping the `finalAttrs` pattern, since it's not actually used?

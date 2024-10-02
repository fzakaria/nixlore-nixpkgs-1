From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] seabios refactors
Date: Wed, 02 Oct 2024 22:17:59 +0000
Message-ID: <342692.rc1785305063@nixpkgs.nixlore.dev>
In-Reply-To: <342692.rc1785241335@nixpkgs.nixlore.dev>
References: <342692@nixpkgs.nixlore.dev> <342692.rc1785241335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342692#discussion_r1785305063
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -64,9 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = with lib.licenses; [ lgpl3Plus ];
>      maintainers = with lib.maintainers; [ AndersonTorres ];
> -    platforms = lib.systems.inspect.patternLogicalAnd
> -      lib.systems.inspect.patterns.isUnix
> -      lib.systems.inspect.patterns.isx86;
> +    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isUnix lib.systems.inspect.patterns.isx86;

String-y platforms are considered legacy (https://github.com/NixOS/nixpkgs/blob/fd698a4ab779fb7fb95425f1b56974ba9c2fa16c/lib/meta.nix#L208)

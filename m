From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] seabios refactors
Date: Wed, 02 Oct 2024 20:56:24 +0000
Message-ID: <342692.rc1785241335@nixpkgs.nixlore.dev>
In-Reply-To: <342692.patch.dd122c58b1e4@nixpkgs.nixlore.dev>
References: <342692@nixpkgs.nixlore.dev> <342692.patch.dd122c58b1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342692#discussion_r1785241335
X-GitHub-Login: SigmaSquadron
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

```suggestion
    platforms = lib.intersectLists lib.platforms.unix lib.platforms.x86_64;
```

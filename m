From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: rename quake binary to ironwail.
Date: Fri, 31 May 2024 22:00:44 +0000
Message-ID: <303344.rc1622984169@nixpkgs.nixlore.dev>
In-Reply-To: <303344.patch.2a6503421dbf@nixpkgs.nixlore.dev>
References: <303344@nixpkgs.nixlore.dev> <303344.patch.2a6503421dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303344#discussion_r1622984169
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ironwail/default.nix b/pkgs/games/ironwail/default.nix
> @@ -56,15 +67,15 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p "$out/bin"
>      mkdir -p "$out/share/quake"
>      substituteInPlace Makefile --replace "cp ironwail.pak /usr/local/games/quake" "cp ironwail.pak $out/share/quake/ironwail.pak"
> -    substituteInPlace Makefile --replace "/usr/local/games" "$out/bin"
> +    substituteInPlace Makefile --replace "/usr/local/games/quake" "$out/bin/ironwail"

```suggestion
    substituteInPlace Makefile --replace-fail "/usr/local/games/quake" "$out/bin/ironwail"
```

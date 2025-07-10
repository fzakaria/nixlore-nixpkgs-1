From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] game-music-emu: 0.6.3 -> 0.6.4 | source migration
Date: Thu, 10 Jul 2025 13:16:49 +0000
Message-ID: <415836.rc2197710405@nixpkgs.nixlore.dev>
In-Reply-To: <415836.rc2197669251@nixpkgs.nixlore.dev>
References: <415836@nixpkgs.nixlore.dev> <415836.rc2197669251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415836#discussion_r2197710405
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
> @@ -1,21 +1,22 @@
> [...]
> -  src = fetchurl {
> -    url = "https://bitbucket.org/mpyne/game-music-emu/downloads/${pname}-${version}.tar.xz";
> -    sha256 = "07857vdkak306d9s5g6fhmjyxk7vijzjhkmqb15s7ihfxx9lx8xb";
> +  src = fetchFromGitHub {
> +    owner = "libgme";
> +    repo = "game-music-emu";
> +    tag = version;
> +    hash = "sha256-XmPcFfKsEe07hH7f0xMs9hRJshOO/p58Zm9fYsmCCoA=";

On staging `nix-build -A game-music-emu --check` works fine for me. So the source that I have available locally for that hash builds.

When I do `nix-build -A game-music-emu.src --check`, I have to build a few things - that confuses me a bit. I would have expected this would try to recreate the FOD immediately.

And then, indeed, I get a hash mismatch:

```
error: hash mismatch in fixed-output derivation '/nix/store/sfx8rj25by9k0v8i5mirxg7qc2rxli5l-source.drv':
        likely URL: https://github.com/libgme/game-music-emu/archive/refs/tags/0.6.4.tar.gz
         specified: sha256-XmPcFfKsEe07hH7f0xMs9hRJshOO/p58Zm9fYsmCCoA=
            got:    sha256-qGNWFFUUjv2R5e/nQrriAyDJCARISqNB8e5/1zEJ3fk=
```

To me, this looks like something in the fetcher might have changed and be broken (?). It scrolled by to quickly, but I think I had to rebuild something like nghttp2 or so. Could it be that a change to that has been merged before the first time I built this in my nixpkgs-review and now on staging?

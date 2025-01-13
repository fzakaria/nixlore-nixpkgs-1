From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wipe: fix cross-compilation
Date: Mon, 13 Jan 2025 17:27:44 +0000
Message-ID: <373438.rc1913551808@nixpkgs.nixlore.dev>
In-Reply-To: <373438.patch.16238201caa1@nixpkgs.nixlore.dev>
References: <373438@nixpkgs.nixlore.dev> <373438.patch.16238201caa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373438#discussion_r1913551808
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
> @@ -22,12 +27,12 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Secure file wiping utility";
> -    mainProgram = "wipe";
>      homepage = "https://wipe.sourceforge.net/";
> -    license = licenses.gpl2Plus;
> -    platforms = platforms.all;
> -    maintainers = [ maintainers.abbradar ];
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
Does not cross-compile to Windows https://paste.fliegendewurst.eu/E3bUid.log

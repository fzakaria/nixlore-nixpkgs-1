From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscintilla: 2.13.2 -> 2.14.1
Date: Fri, 21 Feb 2025 15:19:07 +0000
Message-ID: <377360.rc1965668991@nixpkgs.nixlore.dev>
In-Reply-To: <377360.patch.717e5ab690bf@nixpkgs.nixlore.dev>
References: <377360@nixpkgs.nixlore.dev> <377360.patch.717e5ab690bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377360#discussion_r1965668991
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -64,10 +64,10 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>      homepage = "https://www.riverbankcomputing.com/software/qscintilla/intro";
> -    license = with licenses; [ gpl3 ]; # and commercial
> -    maintainers = with maintainers; [ peterhoeg ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ peterhoeg ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.unix
```

Darwin is supported by upstream.

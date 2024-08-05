From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 14:33:47 +0000
Message-ID: <332229.rc1704218287@nixpkgs.nixlore.dev>
In-Reply-To: <332229.rc1704215363@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.rc1704215363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1704218287
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -159,116 +162,145 @@ let
> [...]
>      license = lib.licenses.unfree;
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      maintainers = with lib.maintainers; [
>        jnsgruk
>        johnrtitor
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];

Yea, some programs bundle both x86 and arm64 support into single "app"

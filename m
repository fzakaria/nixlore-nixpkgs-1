From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Tue, 20 Aug 2024 09:33:11 +0000
Message-ID: <335737.rc1723006071@nixpkgs.nixlore.dev>
In-Reply-To: <335737.rc1722997458@nixpkgs.nixlore.dev>
References: <335737@nixpkgs.nixlore.dev> <335737.rc1722997458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335737#discussion_r1723006071
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -119,7 +100,11 @@ in stdenv.mkDerivation rec {
>      changelog = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ aidalgol ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
> +    # Heroic may work on nix-darwin, but it needs a dedicated maintainer for the platform.

There was a change to the upstream build that puts `x64` in the path to the helper binaries, so it looks as if they are starting to hard-code assumptions about the platform.  As for ARM Linux and Darwin in general, Heroic may theoretically run, but any game you try to launch almost certainly will not, and that is the entire point of the application.

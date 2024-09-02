From: "matteo4375" <matteo4375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Mon, 02 Sep 2024 15:46:12 +0000
Message-ID: <326374.rc1741085168@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc1740155861@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc1740155861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1741085168
X-GitHub-Login: matteo4375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -41,16 +49,51 @@ let
> [...]
> +      runHook postInstall
> +    '';
> +
> +    desktopItems = [ desktopItem ];
> +  };
> +in
> +buildFHSEnv {
> +  name = pname;

when you try to run minecraft with that change you get
`error: unable to execute '/nix/store/6ppgd4brym6acbrng4qhclfka15x1221-minecraft-launcher-1.0/bin/minecraft-launcher': No such file or directory`
because the binary got renamed to minecraft-launcher-1.0 but nix run is trying to run mineraft-launcher

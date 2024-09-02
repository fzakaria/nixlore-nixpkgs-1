From: "matteo4375" <matteo4375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Mon, 02 Sep 2024 15:49:56 +0000
Message-ID: <326374.rc1741088964@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc1740155861@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc1740155861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1741088964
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

i can fix it by changing meta.mainProgram to `"${pname}-${version}"` but i dont know if that is a good idea

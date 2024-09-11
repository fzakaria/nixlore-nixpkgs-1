From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-run: make free and create version without steam
Date: Wed, 11 Sep 2024 03:22:50 +0000
Message-ID: <334773.rc1753067249@nixpkgs.nixlore.dev>
In-Reply-To: <334773.rc1746179376@nixpkgs.nixlore.dev>
References: <334773@nixpkgs.nixlore.dev> <334773.rc1746179376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334773#discussion_r1753067249
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -344,6 +344,10 @@ in buildFHSEnv rec {
>        description = "Run commands in the same FHS environment that is used for Steam";
>        mainProgram = "steam-run";
>        name = "steam-run";
> +      # steam-run itself is just a script that lives in nixpkgs (which is licensed under MIT).
> +      # steam is a dependency and already unfree, so normal steam-run will not install without
> +      # allowing unfree packages or appropriate `allowUnfreePredicate` rules.
> +      license = lib.licenses.mit;

runCommand should be free by default but it's actually inheriting the meta from steam, so that's why we need to override here.

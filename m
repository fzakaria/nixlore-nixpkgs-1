From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-run: make free and create version without steam
Date: Mon, 09 Sep 2024 22:36:23 +0000
Message-ID: <334773.rc1751017768@nixpkgs.nixlore.dev>
In-Reply-To: <334773.rc1746179376@nixpkgs.nixlore.dev>
References: <334773@nixpkgs.nixlore.dev> <334773.rc1746179376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334773#discussion_r1751017768
X-GitHub-Login: quantenzitrone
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

It just bugged me that I had to add `steam-run` to `allowUnfreePredicate` even though `steam-run` itself is not unfree.

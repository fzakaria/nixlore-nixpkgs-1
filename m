From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Sat, 25 Jan 2025 03:39:34 +0000
Message-ID: <375423.rc1929455410@nixpkgs.nixlore.dev>
In-Reply-To: <375423.rc1929443846@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.rc1929443846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1929455410
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,13 +2,15 @@
> [...]
>  buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  # Use umu-launcher-unwrapped from the package args, to simplify overriding
> -  targetPkgs = _: [ umu-launcher-unwrapped ];
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ] ++ extraPkgs pkgs;
> +  multiPkgs = extraLibraries;

I've opted to simply place the comment back where it was, instead of the suggested formatting.

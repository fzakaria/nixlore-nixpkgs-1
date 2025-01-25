From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sat, 25 Jan 2025 21:08:08 +0000
Message-ID: <376792.rc1929609920@nixpkgs.nixlore.dev>
In-Reply-To: <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929609920
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -264,11 +264,10 @@ rec {
> [...]
>                (mitm-cache.setupHook)
> -              (substituteAll {
> -                src = ./setup-hook.sh;
> +              (replaceVars ./setup-hook.sh {
>                  # jdk used for keytool
>                  inherit (gradle) jdk;
> -                init_script = ./init-build.gradle;
> +                init_script = "${./init-build.gradle}";

Avoiding another tricky issue.

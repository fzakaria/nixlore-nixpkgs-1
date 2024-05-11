From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: add enableSystemd option
Date: Sat, 11 May 2024 14:11:10 +0000
Message-ID: <310830.rc1597454991@nixpkgs.nixlore.dev>
In-Reply-To: <310830.rc1597450060@nixpkgs.nixlore.dev>
References: <310830@nixpkgs.nixlore.dev> <310830.rc1597450060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310830#discussion_r1597454991
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -95,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]))
>    ] ++ lib.optionals enableGeoLocation [
>      geoclue2
> +  ] ++ lib.optionals enableSystemd [
> +    systemdMinimal # libsystemd

Generally in Nixpkgs people (not so much me) have been moving away from `lib.optional`, because it's apparently confusing to newcomers and easy to make mistakes with. (If you accidentally do `lib.optional cond [` in `buildInputs` you end up with a nested array which is omitted from `buildInputs`.)

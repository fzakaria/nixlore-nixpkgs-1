From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: use separate runtime directories for each service
Date: Wed, 25 Oct 2023 18:42:45 +0000
Message-ID: <263315.rc1372179922@nixpkgs.nixlore.dev>
In-Reply-To: <263315.patch.413011ddf462@nixpkgs.nixlore.dev>
References: <263315@nixpkgs.nixlore.dev> <263315.patch.413011ddf462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263315#discussion_r1372179922
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -254,9 +254,10 @@ in
>        DynamicUser = true;
>        User = "kea";
>        ConfigurationDirectory = "kea";
> -      RuntimeDirectory = "kea";
>        StateDirectory = "kea";
>        UMask = "0077";
> +    } // lib.optionalAttrs (lib.versionOlder config.system.stateVersion "23.11") {
> +      RuntimeDirectory = "kea";

If this is indeed a bug, we should not tie this to the stateVersion and fix it for everyone.

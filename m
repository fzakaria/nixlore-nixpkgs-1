From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add doc & test for listen to all interfaces
Date: Thu, 16 Apr 2026 10:07:45 +0000
Message-ID: <347823.rc3092393298@nixpkgs.nixlore.dev>
In-Reply-To: <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev> <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823#discussion_r3092393298
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -137,7 +137,14 @@ in
>      host = mkOption {
>        type = types.str;
>        default = "localhost";
> -      description = "The host that immich will listen on.";
> +      example = ""; # all interfaces
> +      # hint: the use of "" for IMMICH_HOST is not documented
> +      # see https://docs.immich.app/install/environment-variables/#ports
> +      # or https://github.com/immich-app/immich/blob/767caf9bfec2ec74ebdef6f58643ee9505da8550/docs/docs/install/environment-variables.md?plain=1#L70

Perhaps the actual code should be linked as well:
https://github.com/immich-app/immich/blob/60f4dedb2991c8356d2977f1dc9cfa2cf666788c/server/src/app.common.ts#L90

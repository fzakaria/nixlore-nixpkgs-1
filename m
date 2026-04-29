From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add doc & test for listen to all interfaces
Date: Wed, 29 Apr 2026 10:42:51 +0000
Message-ID: <347823.rc3160329748@nixpkgs.nixlore.dev>
In-Reply-To: <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev> <347823.patch.87ce79b04348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823#discussion_r3160329748
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -137,7 +137,15 @@ in
> [...]
> +      example = ""; # all interfaces
> +      # hint: the use of "" for IMMICH_HOST is not documented
> +      # see https://docs.immich.app/install/environment-variables/#ports
> +      # or https://github.com/immich-app/immich/blob/767caf9bfec2ec74ebdef6f58643ee9505da8550/docs/docs/install/environment-variables.md?plain=1#L70
> +      # impl: https://github.com/immich-app/immich/blob/60f4dedb2991c8356d2977f1dc9cfa2cf666788c/server/src/app.common.ts#L90
> +      description = ''
> +        The host that immich will listen on.
> +        Set to `""` to listen on all interfaces.

The note that `IMMICH_HOST=""` is an undocumented upstream behavior is currently only in source comments, so users reading the rendered option docs won’t see the caveat. Consider including a short warning in the option `description` (e.g., that this relies on undocumented Immich behavior and may change) rather than only in `#` comments.
```suggestion
        Set to `""` to listen on all interfaces.
        Note that using `""` relies on undocumented Immich behavior and may change in a future upstream release.
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Fri, 11 Dec 2026 20:06:24 +0000
Message-ID: <488057.rc4893246639@nixpkgs.nixlore.dev>
In-Reply-To: <488057.patch.3162d97497fc@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.patch.3162d97497fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r4893246639
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -132,6 +142,31 @@ in
> [...]
> +        null if system.stateVersion < 27.05
> +        [] otherwise
> +      '';
> +      example = [
> +        "/media/immich/external-library"
> +      ];
> +      description = ''
> +        List of additional paths to be used for external libraries within

This should mention that libraries only need to be added for write access.

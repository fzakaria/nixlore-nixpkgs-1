From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Fri, 11 Dec 2026 20:04:58 +0000
Message-ID: <488057.rc4893228847@nixpkgs.nixlore.dev>
In-Reply-To: <488057.patch.3162d97497fc@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.patch.3162d97497fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r4893228847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -132,6 +142,31 @@ in
>        default = "/var/lib/immich";
>        description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";
>      };
> +    additionalExternalLibraryLocations = mkOption {
> +      type = with types; nullOr (listOf path);
> +      default = if versionOlder config.system.stateVersion "27.05" then null else [ ];

Let's please not use `stateVersion`. This is what release notes are for.

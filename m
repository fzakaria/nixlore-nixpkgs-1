From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 19:26:37 +0000
Message-ID: <267983.rc1409770199@nixpkgs.nixlore.dev>
In-Reply-To: <267983.rc1409632066@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.rc1409632066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409770199
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -142,16 +142,23 @@ in
> [...]
> -        fi
> -      '';
> +      # This needs to be a separate service. The yggdrasil service fails if
> +      # this is put into its preStart.
> +      systemd.services.yggdrasil-persistent-keys = lib.mkIf cfg.persistentKeys {
> +        wantedBy = [ "multi-user.target" ];
> +        before = [ "yggdrasil.service" ];
> +        unitConfig.DefaultDependencies = false;

Here `DefaultDependencies=false` actually wasn't needed. I removed it.

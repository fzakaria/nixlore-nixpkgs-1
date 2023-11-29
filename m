From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:20:00 +0000
Message-ID: <267983.rc1409632066@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.af87c19427b9@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.af87c19427b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409632066
X-GitHub-Login: philiptaron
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

Yadda on the `oneshot` and `DefaultDependencies=false` questions.

I'll omit these comments for the rest of the review.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Sat, 30 Aug 2025 16:08:28 +0000
Message-ID: <387274.rc2312004415@nixpkgs.nixlore.dev>
In-Reply-To: <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2312004415
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,435 @@
> [...]
> +        List of Systemd services to require and wait for when starting the application service,
> +        such as the Matrix homeserver if it's running on the same host.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.postgresql = optionalAttrs cfg.createDatabase {

shouldn't this be an mkIf?

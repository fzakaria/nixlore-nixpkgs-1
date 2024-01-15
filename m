From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:41:20 +0000
Message-ID: <264087.rc1452759038@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375510214@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375510214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452759038
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +        ]);
> +        TemporaryFileSystem = "/data:rw /var/lib:ro";
> +        BindPaths = "/var/lib/${cfg.storagePath}:/data";
> +        StateDirectory = "${cfg.storagePath}";
> +        ReadOnlyPaths = "/run/dbus";
> +
> +        # Hardening bits
> +        CapabilityBoundingSet = [ "" ];

Done.

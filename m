From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: add user-given path to ReadWritePaths
Date: Wed, 15 Jan 2025 05:46:02 +0000
Message-ID: <373114.rc1915972565@nixpkgs.nixlore.dev>
In-Reply-To: <373114.patch.97f27249297b@nixpkgs.nixlore.dev>
References: <373114@nixpkgs.nixlore.dev> <373114.patch.97f27249297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373114#discussion_r1915972565
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -125,18 +125,35 @@ in
> [...]
> +          ExecStart = "${cfg.package}/bin/garage server";
> +
> +          StateDirectory = lib.mkIf isDefaultStateDirectory "garage";
> +          DynamicUser = lib.mkDefault true;
> +          ProtectHome = true;
> +          NoNewPrivileges = true;
> +          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +          ReadWritePaths = lib.optional (!isDefaultReadWritePaths) (

I don't think you need the `optional` here. If none of the paths are outside the state dir, the filter will just set `ReadWritePaths` to an empty list anyway, giving the same effect.

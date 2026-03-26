From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 26 Mar 2026 10:37:21 +0000
Message-ID: <387274.rc2993893616@nixpkgs.nixlore.dev>
In-Reply-To: <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2993893616
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,435 @@
> [...]
> +            type = types.str;
> +            default = "";
> +            description = ''
> +              Corresponds to the server_name in the Synapse configuration file.
> +            '';
> +          };
> +          matrix.secret = mkOption {
> +            type = types.str;

This should allow (and be defaulted to) `null`. With the current implementation, `secret` will be an empty string in the config and will override the value provided by `secret_path`, which will break the connection to synapse.

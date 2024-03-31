From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 19:08:43 +0000
Message-ID: <296718.rc1545787229@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545671696@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545671696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545787229
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +        matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) {
> +          wants = [ cfg.registrationServiceUnit ];
> +          after = [ cfg.registrationServiceUnit ];
> +          serviceConfig = {
> +            # Allow synapse to read the registration file
> +            ReadWritePaths = [ (fullDataDir cfg) ];
> +          };
> +        };

This didn't merge properly, I changed the way to set `systemd.services`, now it's okay, there is even a test with both facebook and instagram.

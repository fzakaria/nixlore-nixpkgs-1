From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sat, 04 Nov 2023 14:42:46 +0000
Message-ID: <265071.rc1382408831@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382398762@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382398762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382408831
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -80,8 +80,11 @@ in
> [...]
>  
> -    systemd.services.matrix-sliding-sync = {
> -      after = lib.optional cfg.createDatabase "postgresql.service";
> +    systemd.services.matrix-sliding-sync = rec {
> +      after =
> +        lib.optional cfg.createDatabase "postgresql.service"
> +        ++ lib.optional config.services.matrix-synapse.enable "matrix-synapse.service";
> +      wants = after;

The automatic restart is meant to describe the `Restart` and `RestartSec` options set in the service.
I don't have logs right now but I did have sporadic issues with `matrix-sliding-sync.service` failing to start because it couldn't reach the upstream homeserver. On deployments where both the sync proxy and the homeserver are running on the same host, `Wants` and `After` make sure the sync proxy isn't started without the homeserver (though we could change this to `Requires` if we want to). On deployments where sync proxy and homeserver are running on different hosts, the `Restart` and `RestartSec` make sure the sync proxy is restarted automatically when it fails.

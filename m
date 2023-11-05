From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sun, 05 Nov 2023 16:39:27 +0000
Message-ID: <265071.rc1382607168@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382398762@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382398762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382607168
X-GitHub-Login: Ma27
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

> The automatic restart is meant to describe the Restart and RestartSec options set in the service

OK never mind then, I misunderstood you then, I thought this was about actions to the synapse service being propagated to sliding sync. Fwiw, I agree about after/wants here.

> but I did have sporadic issues with matrix-sliding-sync.service failing to start because it couldn't reach the upstream homeserver

The example above is about a restart only, I haven't checked closely how it behaves on startup.

Nothing else to discuss here IMHO, so I'll resolve.

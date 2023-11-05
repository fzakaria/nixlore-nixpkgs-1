From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sun, 05 Nov 2023 16:34:18 +0000
Message-ID: <265071.rc1382606533@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382398841@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382398841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382606533
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -80,8 +80,11 @@ in
> [...]
>      };
>  
> -    systemd.services.matrix-sliding-sync = {
> -      after = lib.optional cfg.createDatabase "postgresql.service";
> +    systemd.services.matrix-sliding-sync = rec {
> +      after =
> +        lib.optional cfg.createDatabase "postgresql.service"
> +        ++ lib.optional config.services.matrix-synapse.enable "matrix-synapse.service";

>  (see mautrix-whatsapp or appservice-discord for examples)

One of the reasons is probably that these modules are older than worker support.

> which only exists when using workers and this way the configuration becomes a bit simpler

What about checking if we have workers on the system and use either target or service?

Unless the sliding sync proxy strictly depends on the main process only no matter how/what workers are configured of course.

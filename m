From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sun, 05 Nov 2023 20:47:12 +0000
Message-ID: <265071.rc1382644108@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382398841@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382398841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382644108
X-GitHub-Login: 999eagle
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

I've added a new option `config.services.matrix-synapse.serviceUnit` now which is either `matrix-synapse.service` or `matrix-synapse.target`. That way, other modules don't need to check for worker support and can just add an `After`/`Wants` dependency on the new option. Do you think this is a good idea?

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sat, 04 Nov 2023 13:52:52 +0000
Message-ID: <265071.rc1382398841@nixpkgs.nixlore.dev>
In-Reply-To: <265071.patch.8627e0ef5899@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.patch.8627e0ef5899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382398841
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

Does it fail because synapse itself is unreachable or because of $worker not being there? If the latter is the case, we'd probably want to use `matrix-synapse.target` here.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 05:15:25 +0000
Message-ID: <264331.rc1379604636@nixpkgs.nixlore.dev>
In-Reply-To: <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379604636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +        # Mounts will be required by the daemon service anyways so there's no
> +        # need add RequiresMountsFor= or something similar.
> +        requires = [ "guix-daemon.service" ];
> +        after = [ "guix-daemon.service" ];
> +        partOf = [ "guix-daemon.service" ];
> +
> +        preStart = lib.mkIf cfg.publish.generateKeyPair ''
> +          # Checking if the keypair is present since both will be read by the

Those 3 lines can be combined into: generate keys if they are missing

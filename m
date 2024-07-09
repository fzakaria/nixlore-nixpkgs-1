From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 09 Jul 2024 09:31:05 +0000
Message-ID: <324127.rc1670128331@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1669014142@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1669014142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1670128331
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,247 @@
> [...]
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Whether to open the immich port in the firewall";
> +    };
> +    user = mkOption {
> +      type = types.str;
> +      default = "immich";

Those are discouraged, declarative users have their ids persisted as part of NixOS' state.

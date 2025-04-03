From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Thu, 03 Apr 2025 21:54:59 +0000
Message-ID: <394995.rc2027793005@nixpkgs.nixlore.dev>
In-Reply-To: <394995.patch.7da9ff9fabf1@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.patch.7da9ff9fabf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2027793005
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,140 @@
> [...]
> +                description = ''
> +                  Specifies the address to bind to for listening.
> +                '';
> +              };
> +
> +              cluster_address = lib.mkOption {
> +                type = lib.types.str;
> +                default = "127.0.0.1:8201";

imho this default doesn't make much sense - cluster_addr must be reachable from other nodes so one would have to declare it in any case if they want a functional cluster. I'd recommend either to drop it completely or replace it with `0.0.0.0:8201`.

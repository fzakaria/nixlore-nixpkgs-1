From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sat, 02 Mar 2024 18:54:50 +0000
Message-ID: <278811.rc1510020917@nixpkgs.nixlore.dev>
In-Reply-To: <278811.patch.dd2c6b0538f2@nixpkgs.nixlore.dev>
References: <278811@nixpkgs.nixlore.dev> <278811.patch.dd2c6b0538f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278811#discussion_r1510020917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -193,8 +201,7 @@ in {
>          ProtectHome = "true";
>          ProtectSystem = "strict";
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> -        StateDirectory = "bitwarden_rs";
> -        StateDirectoryMode = "0700";
> +        BindPaths = [ cfg.stateDir ];

We can keep StateDirecotry base using builtins.baseNameOf.

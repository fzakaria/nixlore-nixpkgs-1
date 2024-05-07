From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Tue, 07 May 2024 20:03:50 +0000
Message-ID: <306457.rc1593002765@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1592984395@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1592984395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1593002765
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -616,19 +622,21 @@ in
>          # System Call Filtering
>          SystemCallArchitectures = "native";
>          SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" "setrlimit" ];
> +      } // lib.optionalAttrs (cfg.settings.server.SSH_PORT < 1024) {
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
> +        PrivateUsers = false;

Updated this!

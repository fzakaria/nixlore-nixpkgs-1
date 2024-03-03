From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sun, 03 Mar 2024 23:06:32 +0000
Message-ID: <292851.rc1510421783@nixpkgs.nixlore.dev>
In-Reply-To: <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
References: <292851@nixpkgs.nixlore.dev> <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292851#discussion_r1510421783
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -194,18 +202,21 @@ in {
> [...]
>          ProtectSystem = "strict";
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> -        StateDirectory = "bitwarden_rs";
> -        StateDirectoryMode = "0700";
>          Restart = "always";
> -      };
> +      } // (if lib.hasPrefix "/var/lib/" cfg.stateDir then {
> +        StateDirectory = builtins.baseNameOf cfg.stateDir;

```suggestion
        StateDirectory = lib.removePrefix "/var/lib/" cfg.stateDir;
```
because otherwise e.g. `/var/lib/foo/bar` wouldn't work

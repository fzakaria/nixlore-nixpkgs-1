From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 18:05:50 +0000
Message-ID: <324127.rc1693432733@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1693432733
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,283 @@
> [...]
> +        Group = cfg.group;
> +      };
> +    };
> +
> +    systemd.services.immich-machine-learning = mkIf cfg.machine-learning.enable {
> +      description = "immich machine learning";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];

```suggestion
      wantedBy = [ "multi-user.target" ];
      environment = cfg.machine-learning.environment;
```
The option is otherwise not used.

From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Thu, 13 Feb 2025 22:50:47 +0000
Message-ID: <381333.rc1955319333@nixpkgs.nixlore.dev>
In-Reply-To: <381333.patch.e00090dddf76@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev> <381333.patch.e00090dddf76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#discussion_r1955319333
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -392,6 +392,25 @@ in
> [...]
> +            echo "Galera cluster detected, waiting for node to be synced..."
> +            while true; do
> +              STATE=$(${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW STATUS LIKE 'wsrep_local_state_comment'" | ${pkgs.gawk}/bin/awk '{print $2}')
> +              if [ "$STATE" = "Synced" ]; then
> +                echo "Node is synced"
> +                break
> +              else
> +                echo "Current state: $STATE. Waiting for 1 second..."

```suggestion
                echo "Current state: $STATE - Waiting for 1 second..."
```

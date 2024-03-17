From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 17 Mar 2024 17:12:14 +0000
Message-ID: <296361.rc1527564671@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1527558465@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1527558465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1527564671
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,121 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        WT_BIND = "${cfg.address}:${toString cfg.port}";
> +      };
> +      serviceConfig = {
> +        ExecStart = "${exe}";
> +        WorkingDirectory = cfg.stateDir;
> +        User = cfg.user;

Shouldn't have any issues with `DynamicUser`. I'm bit low on systemd-unit knowledge in this area and will read more.

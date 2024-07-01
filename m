From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Mon, 01 Jul 2024 05:37:47 +0000
Message-ID: <318892.rc1660486255@nixpkgs.nixlore.dev>
In-Reply-To: <318892.rc1660461682@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.rc1660461682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1660486255
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -0,0 +1,85 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    systemd.services.taskchampion-sync-server = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {

> Is `Restart = "always"` needed here to ensure high availability?

In my experience this service never crashed or something like that after my Laptop's hibernation / sleeps, so I don't see a reason to make such an effort.

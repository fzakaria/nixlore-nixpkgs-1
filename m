From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Thu, 22 May 2025 18:24:30 +0000
Message-ID: <355025.rc2103167486@nixpkgs.nixlore.dev>
In-Reply-To: <355025.rc1942188247@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.rc1942188247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r2103167486
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,467 @@
> [...]
> +            Restart = "on-failure";
> +            RestartSec = "30s";
> +            RestrictRealtime = true;
> +            RestrictSUIDSGID = true;
> +            SystemCallArchitectures = "native";
> +            SystemCallErrorNumber = "EPERM";
> +            SystemCallFilter = [ "@system-service" ];
> +            UMask = 27;

`systemd.exec(5)` just mentions it being interpreted as octal and nothing about leading zeros being required.

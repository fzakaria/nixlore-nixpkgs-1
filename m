From: "Pavuucek" <Pavuucek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Mon, 14 Jul 2025 20:30:33 +0000
Message-ID: <380731.rc2205753314@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2205753314
X-GitHub-Login: Pavuucek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,108 @@
> [...]
> +        LockPersonality = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateTmp = true;
> +        PrivateUsers = true;
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;

Hi, i've done some testing and ProtectHome should be "read-only", not true. I have /home on separate drive and if set to true it shows usage as zero in graphs.

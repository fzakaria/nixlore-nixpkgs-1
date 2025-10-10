From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 00:35:53 +0000
Message-ID: <380731.rc2418246140@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2205753314@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2205753314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2418246140
X-GitHub-Login: h7x4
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

Looking at the pictures from the project readme, it looks like the service has a feature for monitoring disk usage. Could it be that the agent (not the hub) won't get access to anything under `/home` with it marked as private, and therefore reports disk usage incorrectly? I imagine it will still get the overall disk usage correct, just not for `/home` and other blocked off paths maybe?

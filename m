From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Thu, 14 Aug 2025 00:22:40 +0000
Message-ID: <403310.rc2274917683@nixpkgs.nixlore.dev>
In-Reply-To: <403310.patch.c156fc5dbe81@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.patch.c156fc5dbe81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2274917683
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> 
> -      preStart = ''
> -        mkdir -p ${cfg.dataDir}
> -        chown ${user} ${cfg.dataDir}
> -      '';
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;

Since there's only one service, can we use systemd's DynamicUser feature here?

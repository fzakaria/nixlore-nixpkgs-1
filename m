From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Wed, 10 Dec 2025 16:15:13 +0000
Message-ID: <403310.rc2607312045@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274917683@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274917683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2607312045
X-GitHub-Login: aciceri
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

I think it's a good suggestion, honestly I'm creating an user and a group only because this is how it worked before. But if possible and if you agree I would leave this to another PR, this one already stalled one time and I would like to just get it merged now.

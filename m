From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 12 Jun 2025 14:13:12 +0000
Message-ID: <416148.rc2142884093@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2142884093
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,362 @@
> [...]
> +      # make sure traefik places plugins in local dir instead of /
> +      traefik.serviceConfig.WorkingDirectory = "${cfg.dataDir}/config/traefik";
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0755 pangolin fossorial - - "
> +      "d '${cfg.dataDir}/config' 0755 pangolin fossorial - -"
> +      "d '${cfg.dataDir}/config/letsencrypt' 0755 traefik traefik - - "

I assume no Fossorial utilities will ever need to access the Let's Encrypt certificates?

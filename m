From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 13 Jun 2025 16:25:39 +0000
Message-ID: <416148.rc2145475228@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2142876774@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2142876774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2145475228
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,362 @@
> [...]
> +      };
> +      # make sure traefik places plugins in local dir instead of /
> +      traefik.serviceConfig.WorkingDirectory = "${cfg.dataDir}/config/traefik";
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0755 pangolin fossorial - - "
> +      "d '${cfg.dataDir}/config' 0755 pangolin fossorial - -"

does declaring it as a tmpfile rule make it world-readable?? If so, whats the alternative? Prestart script to make the dirs?

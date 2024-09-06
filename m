From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 16:02:20 +0000
Message-ID: <279011.rc1747364581@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747364581
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +            mapAttrsToList (
> +              l: c: "ln -sf ${settingsFormat.generate "gancio-${l}-locale.json" c} user_locale/${l}.json"
> +            ) cfg.userLocale
> +          )}
> +
> +          rm -f plugins/*
> +          ${concatMapStringsSep "\n" (p: "ln -sf ${p} plugins/") cfg.plugins}
> +        '';

I feel like all of this could be better solved by `systemd.tmpfiles.rules`. Or am I missing something? I'd like to reduce shell scripts to the absolute minimum in modules.

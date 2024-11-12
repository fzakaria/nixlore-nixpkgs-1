From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Tue, 12 Nov 2024 21:21:34 +0000
Message-ID: <353616.rc1838788486@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838535839@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838535839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1838788486
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fusion.nix b/nixos/modules/services/web-apps/fusion.nix
> @@ -0,0 +1,144 @@
> [...]
> +        DB = "/var/lib/fusion/sqlite.db";
> +
> +        TLS_CERT = lib.mkIf (cfg.tls != null) cfg.tls.cert;
> +        TLS_KEY = lib.mkIf (cfg.tls != null) cfg.tls.key;
> +      };
> +
> +      script = ''
> +        export PASSWORD=$(cat $CREDENTIALS_DIRECTORY/fusion)

I don't think so? This is run in a run script that's only run by the systemd user, and $CREDENTIALS_DIRECTORY isn't visible anywhere else (see [systemd docs](https://systemd.io/CREDENTIALS/).

It's not optimal, but you can argue that a program that's designed to only source its password from an unencrypted environmental variable is already unsafe anyway if you have security concerns 🤷🏼‍♀️

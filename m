From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Mon, 09 Dec 2024 07:40:33 +0000
Message-ID: <353616.rc1875507522@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838535839@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838535839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1875507522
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

The thing is that fusion doesn't expect a *path* to the credential, but the whole plain password itself. This is why I mentioned that honestly wanting any amount of actual security on this thing is somewhat futile since it only works with plain passwords 100% visible and readable as an environment variable

See https://github.com/0x2E/fusion/issues/32

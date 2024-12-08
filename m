From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Sun, 08 Dec 2024 02:28:16 +0000
Message-ID: <353616.rc1874599105@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838535839@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838535839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1874599105
X-GitHub-Login: getchoo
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

This is used as an example in the [upstream docs](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#LoadCredential=ID:PATH):

> In order to reference the path a credential may be read from within a ExecStart= command line use "${CREDENTIALS_DIRECTORY}/mycred", e.g. "ExecStart=cat ${CREDENTIALS_DIRECTORY}/mycred"

But next they also give an example of

> In order to reference the path a credential may be read from within a Environment= line use "%d/mycred", e.g. "Environment=MYCREDPATH=%d/mycred".

That may be better to apply here rather than doing it in the script -- assuming it works

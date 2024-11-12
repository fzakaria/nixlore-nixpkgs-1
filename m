From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Tue, 12 Nov 2024 17:50:26 +0000
Message-ID: <353616.rc1838535839@nixpkgs.nixlore.dev>
In-Reply-To: <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1838535839
X-GitHub-Login: SuperSandro2000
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

Isn't this exposing the password in ps?

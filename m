From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 12:58:24 +0000
Message-ID: <386878.rc1986317030@nixpkgs.nixlore.dev>
In-Reply-To: <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986317030
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,261 @@
> [...]
> +          if (cfg.tlsCertFile == null || cfg.tlsKeyFile == null) then
> +            ''
> +              tls_disable = "true"
> +            ''
> +          else
> +            ''
> +              tls_cert_file = "${cfg.tlsCertFile}"
> +              tls_key_file = "${cfg.tlsKeyFile}"

Passing the tls cert file via systemd credentails will work, but they won't change until the unit is restarted. But we could simply use the unix listener and configure and nginx reserve proxy to handle TLS for us? Would this be an acceptable alternative to you?

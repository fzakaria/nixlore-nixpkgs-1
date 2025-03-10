From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Mon, 10 Mar 2025 11:56:43 +0000
Message-ID: <386878.rc1987142694@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986317030@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986317030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1987142694
X-GitHub-Login: tmcl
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

This is a widespread issue throughout NixOS which perhaps needs to be fixed upstream with systemd reloading credentials on a reload — I wonder if there's a reason they don't. Just about nothing works properly once you're using short lived certificates. It's okay if you can use a reverse proxy, but if you have mtls or a non-https use (e.g. postgresql), it involves something extra. I wouldn't let the perfect be the enemy of the good here. Any solution is fine so long as the user is capable of choosing another that reflects their priorities more clearly.

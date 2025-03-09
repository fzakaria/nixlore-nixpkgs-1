From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 22:13:45 +0000
Message-ID: <386878.rc1986433219@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986317030@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986317030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986433219
X-GitHub-Login: brianmay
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

Good question. I think I would be using the nginx reverse proxy, and just copied this from vault. But maybe not required?

Hmmm. Maybe not so fast, I think openbao supports TLS certificate based authentication, which presumably would break. https://openbao.org/docs/auth/cert/

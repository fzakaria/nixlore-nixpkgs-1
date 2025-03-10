From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Mon, 10 Mar 2025 11:43:35 +0000
Message-ID: <386878.rc1987124148@nixpkgs.nixlore.dev>
In-Reply-To: <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1987124148
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,274 @@
> [...]
> +    # openbao in dev mode will refuse to start if its configuration sets listener
> +    ${lib.optionalString (!cfg.dev) ''
> +      listener "tcp" {
> +        address = "${cfg.address}"
> +        ${
> +          if (cfg.tlsCertFile == null || cfg.tlsKeyFile == null) then
> +            ''
> +              tls_disable = "true"

Please require some new option like `cfg.insecure` to enable this. If neither insecure nor (tlsCertFile && tlsKeyFile) are set, then it should be an assertion failure. The openbao documentation explicitly states that it defaults to https and recommends against http, so it is jarring to discover that we reverse that here.

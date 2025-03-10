From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Mon, 10 Mar 2025 21:25:57 +0000
Message-ID: <386878.rc1988047940@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1987124148@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1987124148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1988047940
X-GitHub-Login: brianmay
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

I think upstream concern is that you shouldn't provide a http only service. But that doesn't mean openbao needs to provide the TLS connection. You can have nginx configured as a reverse proxy also. Does this not address the security concerns?

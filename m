From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Mon, 10 Mar 2025 23:51:41 +0000
Message-ID: <386878.rc1988165788@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1987124148@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1987124148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1988165788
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

It's certainly true that there's other ways to achieve a secure connection, but the point is that the person who configures it should be making an explicit decision to have it listen insecurely. Upstream have deliberately chosen to make the system "secure by default, but you can opt for insecurity if if you want to go to the effort of designing an alternative system architecture", and this code changes it to "insecure by default, but you can opt for security". With this design, it's secretly necessary to think about all these other parts - a reverse proxy with tls enabled, making sure your listen address is ::1 or 127.0.0.1 or using a unix socket. So it doesn't address the concerns.

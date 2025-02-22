From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 13:43:41 +0000
Message-ID: <383282.rc1966518362@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966414560@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966414560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966518362
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +384,67 @@ in
> [...]
> +        after = tlsServices;
> +        unitConfig = {
> +          ConditionPathExists = lib.optionals (tlsServices != [ ]) (
> +            map (certName: "${certs.${certName}.directory}/fullchain.pem") certNames.all
> +          );
> +          # Disable rate limiting for this, since it may be triggered quickly
> +          # a bunch of times if a lot of certificates are renewed in quick
> +          # succession. Unlike NGINX, it seems a restart is needed over a

Awesome! I'm not entirely sure *why* it made a difference. Theory: `systemctl reload h2o` would cause systemd to send a SIGTERM to bash. bash would exit, *not* forwarding that SIGTERM onto its child h2o process, which put us in a weird state. Still not entirely sure how we get to the symptom we experienced, though. :shrug:, this is better anyways.

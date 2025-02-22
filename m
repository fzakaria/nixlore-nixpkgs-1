From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 04:41:41 +0000
Message-ID: <383282.rc1966435668@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966414560@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966414560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966435668
X-GitHub-Login: toastal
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

I was able to tweak it to finally pick up the PID by making systemd.tmpfiles, but without the hard restart, we went back to self-signed certs mode :|

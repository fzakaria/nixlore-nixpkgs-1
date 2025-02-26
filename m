From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 03:35:58 +0000
Message-ID: <384730.rc1970851283@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969605371@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969605371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970851283
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/h2o/tls-recommendations.nix b/nixos/tests/web-servers/h2o/tls-recommendations.nix
> @@ -0,0 +1,115 @@
> [...]
> +                openssl = pkgs.openssl_legacy;
> +              }
> +          );
> +          defaultTLSRecommendations = recommendations;
> +          hosts = {
> +            "${domain}" = {
> +              tls = {
> +                inherit port recommendations;

`defaultTLSRecommendations` would be added to all virtual hosts by default but could be overridden by an individual host. Say you want TLSv3 only for all your public self-hosted sites, but need a sub-application to be accessible by decade-old hardware like home automation—this would be a good use case for overriding the default.

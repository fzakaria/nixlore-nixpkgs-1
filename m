From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 00:46:24 +0000
Message-ID: <384730.rc1970737734@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969605371@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969605371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970737734
X-GitHub-Login: jfly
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

That's fair. Do we need to be setting `hosts.${domain}.tls.recommendations` at all, then? That's what threw me for a loop. Isn't setting `defaultTLSRecommendations` (as you're already doing) enough to test what you want to test?

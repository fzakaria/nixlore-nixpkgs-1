From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Tue, 25 Feb 2025 11:46:07 +0000
Message-ID: <384730.rc1969605371@nixpkgs.nixlore.dev>
In-Reply-To: <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1969605371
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

I'm not sure I see the value in a test where the `defaultTLSRecommendations` are the exact same as this host. What are we testing? Wouldn't an implementation that completely ignores the vhost specific tls recommendations still do the exact same thing with this setup?

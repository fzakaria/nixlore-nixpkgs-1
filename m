From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Tue, 25 Feb 2025 15:16:32 +0000
Message-ID: <384730.rc1969993210@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969605371@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969605371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1969993210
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

The approach of following the Mozilla-supported tool seems a lot less arbitrary than Nginx where I guess one set of suites was chosen & it just a boolean. This version a) has options in its enum for level & b) is just pulling from the recommended JSON so my maintenance is just keeping JSON pin up to date rather than the entire versions/suites.

From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 00:43:55 +0000
Message-ID: <384730.rc1970736077@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969596246@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970736077
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -130,23 +157,74 @@ let
> [...]
> +                hasTLSRecommendations = tlsRecommendations != null && mozTLSRecs != null;
> +
> +                tlsRecAttrs = lib.optionalAttrs hasTLSRecommendations (
> +                  let
> +                    recs = mozTLSRecs.${tlsRecommendations};
> +                  in
> +                  # NOTE: OCSP stapling is being ignored since Let’s Encrypt
> +                  # has sunset it

Yeah, I think elaborating (as you've done in your comment above), or removing are best. Your call!

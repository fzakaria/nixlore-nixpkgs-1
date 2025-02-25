From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Tue, 25 Feb 2025 11:39:34 +0000
Message-ID: <384730.rc1969596246@nixpkgs.nixlore.dev>
In-Reply-To: <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1969596246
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

I can't tell which line of code this comment refers to.

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Tue, 25 Feb 2025 15:21:03 +0000
Message-ID: <384730.rc1970002494@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969596246@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970002494
X-GitHub-Login: toastal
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

It is referring to the _using_ the Mozilla JSON & this is the point in the code where we are using the recommendations to create our TLS config. The values about adding stapling are relevant to H2O in that we _can_ set them (not all settings in that JSON correspond to H2O config), but we will be ignoring this one since upstream has an open pull request to disable by default.

However, I _could_ just remove the comment if it is doing more harm than good.

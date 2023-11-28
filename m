From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 28 Nov 2023 13:33:24 +0000
Message-ID: <265857.rc1407770499@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1384707869@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1384707869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1407770499
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -94,14 +123,22 @@ let
> [...]
> +      {
> +        assertion = cfg.database.host != null -> cfg.database.passwordFile != null;
> +        message = "If database host isn't null, database password needs to be set";
> +      }
> +      {
> +        assertion = cfg.serviceScale >= 1;
> +        message = "Service can't be scaled below one instance";
> +      }

Well scaling down to zero is basically the same as setting `enable = false`. Except that we're still (optionally) provisioning a local PostgreSQL database and generating an invalid nginx configuration. I don't know what this would be useful for to be honest.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:31:17 +0000
Message-ID: <265857.rc1384707869@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384707869
X-GitHub-Login: SuperSandro2000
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

I think we can avoid this by using a uint type for the option.

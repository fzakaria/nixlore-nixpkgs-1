From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:08:58 +0000
Message-ID: <379688.rc1943600554@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943600554
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -152,6 +152,31 @@ in
> [...]
> +      type = lib.types.listOf lib.types.str;
> +      description = ''
> +        Endpoints to disable.
> +
> +        Even if authentication is enabled, some endpoints don't require
> +        authentication and allow issuing certificates unauthorized.
> +
> +        https://github.com/cloudflare/cfssl/issues/250

I did try this with the default kubernetes `easyCerts` setup and did manage to get full kubernetes admin from a local user via the insecure endpoint.

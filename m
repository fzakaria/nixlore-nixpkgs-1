From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.5 -> 0.5.0
Date: Sat, 12 Apr 2025 18:07:00 +0000
Message-ID: <398018.rc2040711284@nixpkgs.nixlore.dev>
In-Reply-To: <398018.rc2040591587@nixpkgs.nixlore.dev>
References: <398018@nixpkgs.nixlore.dev> <398018.rc2040591587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398018#discussion_r2040711284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -34,30 +35,53 @@
> [...]
> +      (oldAttrs: {
> +        postPatch =
> +          oldAttrs.postPatch or ""
> +          + ''
> +            substituteInPlace meson.build \
> +              --replace-fail "gupnp-igd-1.0" "gupnp-igd-1.6"
> +          '';
> +      });

I think the other PR is going to take a while because all applications that use libnice and libsoup_2_4 somewhere will then be broken and need fixing.

We can pick [`091ec72` (#395063)](https://github.com/NixOS/nixpkgs/pull/395063/commits/091ec72459b7f59a9357a0e2150ac162b4dc076c) from it but [`43b64d9` (#395063)](https://github.com/NixOS/nixpkgs/pull/395063/commits/43b64d9ef9aad15b0aa8e49fed0823362aa27778) is the breaking commit which we cannot pick.

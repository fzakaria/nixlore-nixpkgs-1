From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.5 -> 0.5.0
Date: Sat, 12 Apr 2025 19:43:34 +0000
Message-ID: <398018.rc2040728279@nixpkgs.nixlore.dev>
In-Reply-To: <398018.rc2040591587@nixpkgs.nixlore.dev>
References: <398018@nixpkgs.nixlore.dev> <398018.rc2040591587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398018#discussion_r2040728279
X-GitHub-Login: GrimmTheShrimp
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

I'd agree in doing the other PR instead of override stacks here. I checked through most other uses of libsoup today - almost all uses of webkit2gtk can be replaced (there will be single digit leaf packages that can't be updated).
WxWidgets is trivial to update.
There is no reason why we can't fully drop libsoup_2_4 within a week, if that is our goal.

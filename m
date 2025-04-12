From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.5 -> 0.5.0
Date: Sat, 12 Apr 2025 07:01:12 +0000
Message-ID: <398018.rc2040591587@nixpkgs.nixlore.dev>
In-Reply-To: <398018.patch.acac22aafcfb@nixpkgs.nixlore.dev>
References: <398018@nixpkgs.nixlore.dev> <398018.patch.acac22aafcfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398018#discussion_r2040591587
X-GitHub-Login: alyssais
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

Please no — can we not just wait for the other PR, or at least pick the libnice change from it?

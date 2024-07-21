From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Sun, 21 Jul 2024 14:28:43 +0000
Message-ID: <308475.rc1685751856@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1685751856
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/xkb.nix b/nixos/modules/services/desktops/xkb.nix
> @@ -0,0 +1,175 @@
> [...]
> +  };
> +
> +  xkb_patched = pkgs.xorg.xkeyboardconfig_custom {
> +    layouts = config.services.xkb.extraLayouts;
> +  };
> +in
> +{
> +  options.services.xkb = {

`environment.xkb` maybe? It's not a _service_, per se.

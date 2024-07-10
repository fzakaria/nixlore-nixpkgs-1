From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflare-warp: init module
Date: Wed, 10 Jul 2024 17:27:20 +0000
Message-ID: <321142.rc1672700657@nixpkgs.nixlore.dev>
In-Reply-To: <321142.rc1646818057@nixpkgs.nixlore.dev>
References: <321142@nixpkgs.nixlore.dev> <321142.rc1646818057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321142#discussion_r1672700657
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Open the `udpPort` port in the firewall.
> +      '';
> +    };

Sometimes you need to keep things enabled by default so it works out of the box. For example [KDE connect also does it](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/kdeconnect.nix).

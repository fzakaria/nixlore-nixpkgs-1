From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Sun, 23 Feb 2025 01:38:14 +0000
Message-ID: <383973.rc1966646447@nixpkgs.nixlore.dev>
In-Reply-To: <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1966646447
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -177,6 +221,14 @@ in
> [...]
> +
> +        {
> +          assertion = !(cfg.mdns.enable && config.services.avahi.enable);
> +          message = ''
> +            mDNS resolution cannot be handled by both systemd-resolved and
> +            Avahi at the same time.
> +          '';
> +        }

I think this assertion will trip on a lot of existing configs. e.g. Enabling GNOME enables avahi by default. If they also have systemd-resolved enabled (which is common on its own, but also enabled from `networking.useNetworkd = true;`, which will hopefully be the default in 25.05), then mdns being enabled by default will trip this.

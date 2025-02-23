From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Sun, 23 Feb 2025 09:11:29 +0000
Message-ID: <383973.rc1966718751@nixpkgs.nixlore.dev>
In-Reply-To: <383973.rc1966646447@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.rc1966646447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1966718751
X-GitHub-Login: Rua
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

Currently, mDNS is silently enabled by default in systemd-resolved. So if people enable Avahi now, how does that not cause problems?

In any case, I think that mDNS should be made opt-in, but doing so would break the setups of anyone who relies on the current default. I don't know how I would go about changing that.

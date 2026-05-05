From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Tue, 05 May 2026 07:31:56 +0000
Message-ID: <383973.rc3186727297@nixpkgs.nixlore.dev>
In-Reply-To: <383973.rc1966646447@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.rc1966646447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r3186727297
X-GitHub-Login: kirelagin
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

IIUC, Avahi doesn’t do much by default. GNOME simply sets `enable = true`, but it doesn’t set `nssmdns4` / `nssmdns6` to `true`, so, to query, the app has to, I presume, talk directly to the avahi-daemon.

For the responder part, they just both bind to the mdns port. I am not sure if only one of them will be responding to the requests or both, but it doesn’t really matter, as the responses will be more-or-less the same.

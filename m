From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:33:56 +0000
Message-ID: <398587.rc2347245879@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347245879
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/settings.nix b/nixos/modules/services/networking/firewalld/settings.nix
> @@ -0,0 +1,202 @@
> [...]
> +        assertion = cfg.settings.FirewallBackend == "nftables" -> config.networking.nftables.enable;
> +        message = ''
> +          FirewallD uses nftables as the firewall backend (by default), but
> +          nftables support isn't enabled. Please read the description of
> +          networking.nftables.enable for possible problems. If using nftables
> +          is not desired, set services.firewalld.settings.FirewallBackend to
> +          "iptables", but be aware that FirewallD has deprecated support for
> +          it, and will override firewall rule set by other services, if any.

Note, unlike option descriptions that are rendered by markdown, warnings and assertions get printed to stderr as-is.

Therefore we may not want such aggressive line wrapping, and may want to consider how we can structure sentences so that they don't need wrapping. Or can be wrapped semantically (i.e. at punctuation).

Not blocking, just a heads up.

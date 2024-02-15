From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 01:58:02 +0000
Message-ID: <288443.rc1490275087@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1490275087
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,189 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        Whether to open the specified ports in the firewall. Also opens port 80
> +        if `ssl.redirect` is enabled.
> +
> +        If `udp.port` is `null`, it is assigned a random port, so this option
> +        will **not** open it in the firewall.

I think it would be worth mentioning that the firewall is opened on all interfaces and no interface filter will be applied in the firewall rule.

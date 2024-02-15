From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 15:11:43 +0000
Message-ID: <288443.rc1491168705@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490275087@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490275087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1491168705
X-GitHub-Login: JManch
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

I'm a little hesitant to say it opens on all interfaces because it's technically possible for a user's firewall config to alter this behavior (as I do in mine). Also I had a look at how other services document the option and they don't seem to mention it.

I'll add a note about the interface filter.

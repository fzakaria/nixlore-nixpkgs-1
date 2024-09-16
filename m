From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Mon, 16 Sep 2024 18:32:50 +0000
Message-ID: <288443.rc1761659865@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1761659865
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,239 @@
> [...]
> +
> +  udpPorts =
> +    optional (settings.UDP_MUX_PORT != null) settings.UDP_MUX_PORT
> +    ++ optional (settings.UDP_WHEP_PORT != null) settings.UDP_WHEP_PORT
> +    ++ optional (settings.UDP_WHIP_PORT != null) settings.UDP_WHIP_PORT;
> +
> +  tcpPorts =
> +    [ httpPort ]

I am sure some people would like to run this behind a reverse proxy, so maybe this should be gated behind an additional option?

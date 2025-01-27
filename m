From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 27 Jan 2025 13:11:50 +0000
Message-ID: <308720.rc1930506287@nixpkgs.nixlore.dev>
In-Reply-To: <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1930506287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
> @@ -0,0 +1,126 @@
> [...]
> +          (lib.getExe cfg.package)
> +          "-config"
> +          (settingsFormat.generate "config.yaml" cfg.settings)
> +        ];
> +        DynamicUser = true;
> +
> +        ### Hardening
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ]; # For ports <= 1024

We could make this conditional on the port setting if it is 1024 or below

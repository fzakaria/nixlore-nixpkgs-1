From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 17 May 2024 14:14:38 +0000
Message-ID: <287236.rc1605079999@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1605079999
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,513 @@
> [...]
> -        Attribute set of Netbird tunnels, each one will spawn a daemon listening on ...
> +        Attribute set of Netbird client daemons, by default each one will:
> +
> +        1. be manageable using dedicated tooling:
> +          - `netbird-<name>` script,
> +          - `Netbird - netbird-<name>` graphical interface when appropriate (see `ui.enable`),
> +        2. run as a `netbird-<name>.service`,
> +        3. listen for incoming remote connections on the port `51830` (`openFirewall` by default),

This is a typo? Looks like the default is port `51820` for old configs and not set for new configs?

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zcfan: init
Date: Sun, 19 Oct 2025 14:25:28 +0000
Message-ID: <433230.rc2443338072@nixpkgs.nixlore.dev>
In-Reply-To: <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev> <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230#discussion_r2443338072
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251019142528.WjWqXYn-BMsrZ7jFjBXVrt5ye61mrkO42AVWqmd7Ppk@z>

> diff --git a/nixos/modules/services/hardware/zcfan.nix b/nixos/modules/services/hardware/zcfan.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ];
> +
> +    environment.systemPackages = [ pkgs.zcfan ];
> +    systemd.packages = [ pkgs.zcfan ];
> +
> +    environment.etc."zcfan.conf".text = cfg.settings;
> +
> +    systemd.services = {

This seems like it's incomplete, there are two more (unreleased?) services upstream that are not part of the package `zcfan-resume` and `zcfan-sleep`. Their usage seems to be detailed in the readme.

https://github.com/cdown/zcfan

Should the package be bumped to an unstable version?

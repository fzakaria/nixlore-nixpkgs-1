From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: refactor
Date: Wed, 17 Jul 2024 11:55:06 +0000
Message-ID: <327099.rc1680922089@nixpkgs.nixlore.dev>
In-Reply-To: <327099.rc1680740591@nixpkgs.nixlore.dev>
References: <327099@nixpkgs.nixlore.dev> <327099.rc1680740591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327099#discussion_r1680922089
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -25,210 +69,260 @@ let
> [...]
> +        documentation = [ "https://frrouting.readthedocs.io/en/latest/setup.html" ];
> +        wants = [ "network.target" ];
> +        after = [
> +          "network-pre.target"
> +          "systemd-sysctl.service"
> +        ];
> +        before = [ "network.target" ];
> +        # onFailure = [ "heartbeat-failed@%n" ];

I'll drop it.

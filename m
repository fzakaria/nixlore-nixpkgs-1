From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: refactor
Date: Wed, 17 Jul 2024 09:31:10 +0000
Message-ID: <327099.rc1680740591@nixpkgs.nixlore.dev>
In-Reply-To: <327099.patch.ecdfb14ef92a@nixpkgs.nixlore.dev>
References: <327099@nixpkgs.nixlore.dev> <327099.patch.ecdfb14ef92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327099#discussion_r1680740591
X-GitHub-Login: thillux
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

NixOS does not have this service definition. Drop this line? I'll see that you kept it here for comparison with upstream systemd definition. But I would vote for dropping it.

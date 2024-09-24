From: "nwjsmith" <nwjsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tigerbeetle: add docs on upgrading, add more systemd hardening
Date: Tue, 24 Sep 2024 13:44:25 +0000
Message-ID: <332899.rc1773384735@nixpkgs.nixlore.dev>
In-Reply-To: <332899.rc1763611397@nixpkgs.nixlore.dev>
References: <332899@nixpkgs.nixlore.dev> <332899.rc1763611397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332899#discussion_r1773384735
X-GitHub-Login: nwjsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/tigerbeetle.md b/nixos/modules/services/databases/tigerbeetle.md
> @@ -35,3 +35,10 @@ Note that the TigerBeetle module won't open any firewall ports automatically, so
> [...]
>  A complete list of options for TigerBeetle can be found [here](#opt-services.tigerbeetle.enable).
>  
> +## Upgrading {#module-services-tigerbeetle-upgrading}
> +
> +Usually, TigerBeetle's [upgrade process](https://docs.tigerbeetle.com/operating/upgrading) only requires replacing the binary used for the servers.
> +This is not directly possible with NixOS since the new binary will be located at a different place in the Nix store.
> +
> +However, since TigerBeetle is managed through systemd on NixOS, the only action you need to take when upgrading is to make sure the version of TigerBeetle you're upgrading to supports upgrades from the version you're currently running.

This is no longer the case after https://github.com/NixOS/nixpkgs/pull/332867

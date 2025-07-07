From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall/nat: use --or-mark and mask to allow other bitmarks to coexist on packets
Date: Mon, 07 Jul 2025 15:08:51 +0000
Message-ID: <329728.rc2190364153@nixpkgs.nixlore.dev>
In-Reply-To: <329728.patch.c6acf65d9dc5@nixpkgs.nixlore.dev>
References: <329728@nixpkgs.nixlore.dev> <329728.patch.c6acf65d9dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329728#discussion_r2190364153
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
> @@ -64,7 +64,7 @@ let
>  
>        # NAT the marked packets.
>        ${optionalString (cfg.internalInterfaces != [ ]) ''

Looks like the `internalInterfaces` option is not covered by the NixOS test, could you please add a test case with `internalInterfaces` option?

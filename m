From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 16:54:07 +0000
Message-ID: <348396.rc1799829001@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799740991@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799740991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799829001
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
> [...]
> +          ProtectKernelTunables = true;
> +          ProtectProc = "invisible";
> +          ProtectSystem = "strict";
> +          RemoveIPC = true;
> +          RestrictAddressFamilies = [
> +            "AF_INET"
> +            "AF_INET6"
> +            "AF_NETLINK"

It's being called unconditionally on non-windows systems.

https://github.com/coturn/coturn/blob/08480ce137c57f93a8a25c57b192444a37f9254e/src/apps/relay/mainrelay.c#L671

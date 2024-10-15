From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Tue, 15 Oct 2024 17:32:23 +0000
Message-ID: <348396.rc1801636258@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799740991@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799740991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1801636258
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

Created this conditional relationship in the latest update.

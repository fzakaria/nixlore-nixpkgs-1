From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 16:51:51 +0000
Message-ID: <348396.rc1799825786@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799762560@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799762560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799825786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
> [...]
> +          ProtectProc = "invisible";
> +          ProtectSystem = "strict";
> +          RemoveIPC = true;
> +          RestrictAddressFamilies = [
> +            "AF_INET"
> +            "AF_INET6"
> +            "AF_NETLINK"
> +            "AF_UNSPEC"

You can us AF_UNSPEC e.g. for IP family agnostic sockets, but I didn't check whether coturn actually only initializes the AF like that, or if it consistently overwrites it.

https://github.com/search?q=repo%3Acoturn%2Fcoturn%20AF_UNSPEC&type=code

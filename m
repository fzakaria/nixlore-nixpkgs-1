From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 22:54:19 +0000
Message-ID: <348396.rc1800208216@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799740991@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799740991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1800208216
X-GitHub-Login: networkException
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

Its only used in a code path for bind address auto discovery, at least setting `listening-ip` avoids this.

It should be fine to keep `AF_NETLINK` to enumerate interfaces but I guess it would be nice if glibc could use some syscall instead of netlink (iirc besides some old proposal for selinux, there's no way to restrain netlink access further than user permissions and maybe capabilities) :shrug:

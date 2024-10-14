From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 15:42:52 +0000
Message-ID: <348396.rc1799740991@nixpkgs.nixlore.dev>
In-Reply-To: <348396.patch.72dd22a02df8@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.patch.72dd22a02df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799740991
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

coturn only needs netlink to do interface discovery (using `getifaddrs(3)`, see https://github.com/bminor/glibc/blob/0c1d2c277a59f08fd3232b33d18644ea890190ea/sysdeps/unix/sysv/linux/ifaddrs.c#L318). Maybe instead of allowing this address family unconditionally, it could be guarded by an option.

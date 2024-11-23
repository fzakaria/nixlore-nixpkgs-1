From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 23 Nov 2024 13:35:58 +0000
Message-ID: <354836.rc1855195712@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1855090276@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1855090276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1855195712
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archivebox.nix b/nixos/modules/services/web-apps/archivebox.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +        RestrictAddressFamilies = [
> +          "AF_UNIX"
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"
> +        ];
> +        RestrictNamespaces = true;

That sounds plausible and should be fairly easy to test, once archivebox is running.

Something general: Instead of removing a hardening option, please disable it and add a comment to show that it was considered and what broke it.

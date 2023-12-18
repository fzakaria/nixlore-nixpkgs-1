From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 05:52:15 +0000
Message-ID: <275126.rc1429531968@nixpkgs.nixlore.dev>
In-Reply-To: <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1429531968
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -1,15 +1,31 @@
> [...]
> +    (
> +      if backend == "iptables" then
> +        iptables
> +      else if backend == "nftables" then
> +        nftables
> +      else
> +        throw "Unknown firewall backend."
> +    )

Nit: The duplicated conditional is a slight code smell. Perhaps there's a cleaner pattern that could be used here.

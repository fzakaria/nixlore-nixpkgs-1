From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-firewall-tool: add nftables support
Date: Mon, 07 Oct 2024 17:11:09 +0000
Message-ID: <324615.rc1790595471@nixpkgs.nixlore.dev>
In-Reply-To: <324615.patch.cabbab19e218@nixpkgs.nixlore.dev>
References: <324615@nixpkgs.nixlore.dev> <324615.patch.cabbab19e218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324615#discussion_r1790595471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -1,15 +1,16 @@
> [...]
>  writeShellApplication {
>    name = "nixos-firewall-tool";
> +
>    text = builtins.readFile ./nixos-firewall-tool.sh;
> -  runtimeInputs = [
> -    iptables
> -  ];
> +  runtimeInputs = [ ({ inherit iptables nftables; }.${backend}) ];

```suggestion
```

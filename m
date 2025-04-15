From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 12:54:18 +0000
Message-ID: <398587.rc2044463286@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044463286
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/settings.nix b/nixos/modules/services/networking/firewalld/settings.nix
> @@ -0,0 +1,133 @@
> [...]
> +        };
> +        FirewallBackend = mkOption {
> +          type = enum [
> +            "nftables"
> +            "iptables"
> +          ];
> +          description = "";
> +          default = "nftables";

Here we have to do some little tricks.
```nix
{
  assertions = [
    {
      assert = cfg.settings.FirewallBackend = "nftables" && networking.nftables.enable;
      message = ''
        FirewallD uses nftables as default firewall backend, but nftables support isn't enabled.
        Please read description of networking.nftables.enable first to know possible drawbacks.
        If using nftables is not desired, you can set services.firewalld.settings.FirewallBackend
        to "iptables", but firewalld will override firewall rule set by other services, if any.
      '';
    }
  ];
}
```

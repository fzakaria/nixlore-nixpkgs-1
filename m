From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: fix nftables reload
Date: Fri, 11 Dec 2026 17:44:35 +0000
Message-ID: <600829.rc4891547212@nixpkgs.nixlore.dev>
In-Reply-To: <600829.patch.c66404ad30a3@nixpkgs.nixlore.dev>
References: <600829@nixpkgs.nixlore.dev> <600829.patch.c66404ad30a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600829#discussion_r4891547212
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211174435.hM4eZNaHwgOOoQVSHwPZoMRZYtk4xiCB4x7bvtwpdTE@z>

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
> @@ -412,6 +412,15 @@ in
> [...]
>              };
> +
> +          # nftables removes all tables when reloading.
> +          # The firewall bouncer only applies new rules to it after first initialisation so all current entries will be missing.
> +          nftables.serviceConfig.ExecReload = lib.mkAfter [
> +            "+systemctl try-restart --no-block crowdsec-firewall-bouncer.service"
> +          ];
> +          firewalld.serviceConfig.ExecReload = lib.mkAfter [

I am not familiar with firewalld so take this with a grain of salt, but as per the [ArchWiki](https://wiki.archlinux.org/title/Firewalld#Usage):

> With the nftables backend, firewalld does not assume complete control over the hosts firewalling. Since nftables allows multiple "namespaces" via tables, firewalld will scope all of its rules, sets, and chains to the firewalld table. Firewalld does not do a complete flush of firewall rules, it will only flush rules in the firewalld table.

Thus, when `firewalld` reloads, it should not remove the rules added by `crowdsec-firewall-bouncer` to the `crowdsec`/`crowdsec6` tables.

However, this does not say anything when the backend is set to use `iptables`.

---

We could for example only add the `firewalld.serviceConfig.ExecReload` if the backend is iptables (`lib.mkIf isIptables ...`).

This would avoid unnecessarily restarting the service when firewalld is reloaded on nftables systems.

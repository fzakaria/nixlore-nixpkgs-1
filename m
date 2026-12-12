From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: fix nftables reload
Date: Sat, 12 Dec 2026 00:09:47 +0000
Message-ID: <600829.rc4895562268@nixpkgs.nixlore.dev>
In-Reply-To: <600829.rc4891547212@nixpkgs.nixlore.dev>
References: <600829@nixpkgs.nixlore.dev> <600829.rc4891547212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600829#discussion_r4895562268
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Nice catch!
Yeah, I think this should do it. I'll apply the changes.

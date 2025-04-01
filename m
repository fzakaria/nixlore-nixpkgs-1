From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Fix failure on read-only /etc when resolveLocalQueries=false
Date: Tue, 01 Apr 2025 14:28:38 +0000
Message-ID: <391738.rc2022981423@nixpkgs.nixlore.dev>
In-Reply-To: <391738.patch.05dc15a6c201@nixpkgs.nixlore.dev>
References: <391738@nixpkgs.nixlore.dev> <391738.patch.05dc15a6c201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391738#discussion_r2022981423
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -149,7 +149,7 @@ in
>            mkdir -m 755 -p ${stateDir}
>            touch ${stateDir}/dnsmasq.leases
>            chown -R dnsmasq ${stateDir}
> -          touch /etc/dnsmasq-{conf,resolv}.conf
> +          ${if cfg.resolveLocalQueries then "touch /etc/dnsmasq-{conf,resolv}.conf" else ""}

Not sure what the purpose of your code is, but you can simplify the code like this.
```suggestion
          ${lib.optionalString cfg.resolveLocalQueries "touch /etc/dnsmasq-{conf,resolv}.conf"}
```

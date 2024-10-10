From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Thu, 10 Oct 2024 21:17:16 +0000
Message-ID: <340054.rc1796110820@nixpkgs.nixlore.dev>
In-Reply-To: <340054.rc1796100673@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.rc1796100673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1796110820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -47,204 +55,247 @@ in {
> [...]
> +            (mkAliasOptionModule ["db_path"] ["database" "sqlite" "path"])
> +            (mkAliasOptionModule ["db_port"] ["database" "postgres" "port"])
> +            (mkAliasOptionModule ["db_type"] ["database" "type"])
> +            (mkAliasOptionModule ["db_user"] ["database" "postgres" "user"])
> +            (mkAliasOptionModule ["dns_config" "base_domain"] ["dns" "base_domain"])
> +            (mkAliasOptionModule ["dns_config" "domains"] ["dns" "search_domains"])
> +            (mkAliasOptionModule ["dns_config" "magic_dns"] ["dns" "magic_dns"])
> +            (mkAliasOptionModule ["dns_config" "nameservers"] ["dns" "nameservers" "global"])

Actually I think either one is problematic because both new and old options are present in the config file:
```
WARN: The "dns_config.nameservers" configuration key is deprecated. Please use "dns.nameservers.global" instead. "dns_config.nameservers" has been removed.
```

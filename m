From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Fri, 11 Oct 2024 07:35:42 +0000
Message-ID: <340054.rc1796548206@nixpkgs.nixlore.dev>
In-Reply-To: <340054.rc1796100673@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.rc1796100673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1796548206
X-GitHub-Login: fpletz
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

I agree that this behaviour is not ideal but we can't add assertions for all breaking config changes from upstream. Otherwise we would need to copy all configuration validation logic from upstream which defeats the purpose of RFC42. Before updating users need to read the release notes - both ours and of the software they are using.

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sun, 10 Mar 2024 01:51:50 +0000
Message-ID: <294489.rc1518703878@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1518703878
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,67 @@
> [...]
> +{
> +  options = {
> +    services.duckdns = {
> +      enable = lib.mkEnableOption (lib.mdDoc "DuckDNS Dynamic DNS Client");
> +
> +      tokenFile = lib.mkOption {
> +        default = null;
> +        type = lib.types.str;

This supports both Nix paths and strings

```suggestion
        type = lib.types.path;
```

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sat, 26 Oct 2024 15:15:22 +0000
Message-ID: <294489.rc1817868285@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1817868285
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,98 @@
> [...]
> +      {
> +        assertion = cfg.domains != null || cfg.domainsFile != null;
> +        message = "Either services.duckdns.domains or services.duckdns.domainsFile has to be defined";
> +      }
> +      {
> +        assertion = !(cfg.domains != null && cfg.domainsFile != null);
> +        message = "Only one of services.duckdns.domains and services.duckdns.domainsFile can be defined";
> +      }

Sorry, I know this is about the third time someone has commented on these assertions. Hopefully final time.

```suggestion
      {
        assertion = lib.xor (cfg.domains != null) (cfg.domainsFile != null);
        message = "Only one of services.duckdns.domains and services.duckdns.domainsFile can be defined";
      }
```

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sun, 10 Mar 2024 01:58:53 +0000
Message-ID: <294489.rc1518704530@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1518704530
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,67 @@
> [...]
> +          domain(s) to be updated
> +          '';
> +      };
> +
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

I think this can use an assertion to make sure either `domains` or `domainsFile` are set
```suggestion
  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = (cfg.domains != null || cfg.domainsFile != null);
        message = "services.duckdns.domains or services.duckdns.domainsFile has to be defined";
      }
    ];
```

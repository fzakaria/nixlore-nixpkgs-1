From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/juicity: init
Date: Tue, 01 Oct 2024 15:36:41 +0000
Message-ID: <296972.rc1783094057@nixpkgs.nixlore.dev>
In-Reply-To: <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
References: <296972@nixpkgs.nixlore.dev> <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296972#discussion_r1783094057
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/juicity.nix b/nixos/modules/services/networking/juicity.nix
> @@ -0,0 +1,108 @@
> [...]
> +      default = { };
> +    };
> +  };
> +
> +  config = mkIf (cfg.instances != { }) {
> +    environment.systemPackages = lib.unique (
> +      lib.foldr (s: acc: acc ++ (optional s.enable s.package)) [ ] (builtins.attrValues cfg.instances)
> +    );

I believe `environment` handles deduplication by itself?

```suggestion
    environment.systemPackages = 
      lib.concatMap (s: optional s.enable s.package) (builtins.attrValues cfg.instances);
```

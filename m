From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add option for flattening rulesetFile
Date: Sun, 04 Feb 2024 01:54:57 +0000
Message-ID: <285813.rc1477161745@nixpkgs.nixlore.dev>
In-Reply-To: <285813.rc1477153428@nixpkgs.nixlore.dev>
References: <285813@nixpkgs.nixlore.dev> <285813.rc1477153428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285813#discussion_r1477161745
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -70,6 +70,17 @@ in
> [...]
> +      default = false;
> +      description = lib.mdDoc ''
> +        Flatten the ruleset file before checking it. This is useful if the ruleset
> +        file includes other files that are read-only in the sandbox environment.
> +
> +        This option will use builtins.readFile instead of include before checking.
> +      '';
> +    };

does this break any existing usecase? without this rulesetFile is partially broken so we could just always use this

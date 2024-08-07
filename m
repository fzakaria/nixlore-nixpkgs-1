From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Wed, 07 Aug 2024 03:30:21 +0000
Message-ID: <331873.rc1706333826@nixpkgs.nixlore.dev>
In-Reply-To: <331873.r2222562548@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev> <331873.r2222562548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1706333826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -159,10 +160,17 @@ in
> [...]
> -      imports = [ ../../modules/misc/nixpkgs/read-only.nix ];
> -    };
> +    defaults = mkMerge [
> +      (mkIf (config.node.pkgs != null) {
> +        nixpkgs.pkgs = config.node.pkgs;
> +      })
> +      (mkIf (config.node.pkgs == null) {
> +        nixpkgs.pkgs = hostPkgs;

```suggestion
        nixpkgs.pkgs = mkDefault hostPkgs;
```

Probably should be this, so that modules can override it without getting a priority conflict.

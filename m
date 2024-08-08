From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Thu, 08 Aug 2024 17:04:17 +0000
Message-ID: <331873.rc1709934932@nixpkgs.nixlore.dev>
In-Reply-To: <331873.r2228426119@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev> <331873.r2228426119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1709934932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -159,10 +160,17 @@ in
> [...]
> -    };
> +    defaults = mkMerge [
> +      (mkIf (config.node.pkgs != null) {
> +        nixpkgs.pkgs = config.node.pkgs;
> +      })
> +      (mkIf (config.node.pkgs == null) {
> +        nixpkgs.pkgs = mkDefault hostPkgs;
> +      })

I'm pretty sure this overrides the normal `nodes.<name>.nixpkgs.config` behavior, silently.
```suggestion
```

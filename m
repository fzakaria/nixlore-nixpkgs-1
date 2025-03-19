From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Wed, 19 Mar 2025 19:39:01 +0000
Message-ID: <391347.rc2004158404@nixpkgs.nixlore.dev>
In-Reply-To: <391347.rc2004129535@nixpkgs.nixlore.dev>
References: <391347@nixpkgs.nixlore.dev> <391347.rc2004129535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391347#discussion_r2004158404
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -71,7 +71,9 @@ let
>      getLabels
>      ;
>  
> -  getAttrs = dir: builtins.fromJSON (builtins.readFile "${dir}/outpaths.json");
> +  getAttrs =
> +    dir:
> +    builtins.fromJSON (builtins.unsafeDiscardStringContext (builtins.readFile "${dir}/outpaths.json"));

Did that!

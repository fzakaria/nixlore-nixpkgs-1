From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Tue, 16 Jan 2024 16:32:01 +0000
Message-ID: <279769.rc1453678938@nixpkgs.nixlore.dev>
In-Reply-To: <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1453678938
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/crust/default.nix b/pkgs/misc/crust/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    , extraConfig ? ""
> +    , extraPatches ? [ ]
> +    , extraMakeFlags ? [ ]
> +    , extraMeta ? { }
> +    , ...
> +    } @ args:
> +
> +    stdenv.mkDerivation (rec {

Nit: it would be better to use `finalAttrs:`, as in https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

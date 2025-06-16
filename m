From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yaml: build executables
Date: Mon, 16 Jun 2025 11:51:50 +0000
Message-ID: <416121.rc2149772447@nixpkgs.nixlore.dev>
In-Reply-To: <416121@nixpkgs.nixlore.dev>
References: <416121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416121#discussion_r2149772447
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1179,6 +1179,10 @@ self: super:
>    # https://github.com/xu-hao/namespace/issues/1
>    namespace = doJailbreak super.namespace;
>  
> +  # yaml doesn't build its executables (json2yaml, yaml2json) by default:
> +  # https://github.com/snoyberg/yaml/issues/194
> +  yaml = addBuildDepend self.optparse-applicative (disableCabalFlag "no-exe" super.yaml);

Can you also add `enableSeparateBinOutput`?

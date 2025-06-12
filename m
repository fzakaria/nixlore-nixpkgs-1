From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yaml: build executables
Date: Thu, 12 Jun 2025 12:42:53 +0000
Message-ID: <416121.rc2142643282@nixpkgs.nixlore.dev>
In-Reply-To: <416121.rc2142595857@nixpkgs.nixlore.dev>
References: <416121@nixpkgs.nixlore.dev> <416121.rc2142595857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416121#discussion_r2142643282
X-GitHub-Login: wolfgangwalther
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
> +

> Otherwise I'm afraid this is pointless bikeshedding

To me, this is not pointless, because I want to learn about that distinction between those two files. But I will stop here, no worries.

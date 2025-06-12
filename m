From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yaml: build executables
Date: Thu, 12 Jun 2025 12:35:18 +0000
Message-ID: <416121.rc2142628306@nixpkgs.nixlore.dev>
In-Reply-To: <416121.rc2142595857@nixpkgs.nixlore.dev>
References: <416121@nixpkgs.nixlore.dev> <416121.rc2142595857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416121#discussion_r2142628306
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

My thinking was "this looks similar to things like `justStaticExecutable`", which is only used in `configuration-nix`, or differently: This is not a change that relates to maintaining the package set, but to be able to expose executables *for use via nixpkgs*.

That's what makes it Nix-specific to me.

(Granted, I have not expressed any of those additional thoughts in my initial comment... - I just came from reading the issue where it was mentioned that this is "likely not to be fixed" :D)

Edit: I might be wrong entirely, too - I'm still learning about the distinction between the two files...

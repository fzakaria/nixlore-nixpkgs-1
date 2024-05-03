From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Fri, 03 May 2024 04:20:25 +0000
Message-ID: <308138.rc1588652315@nixpkgs.nixlore.dev>
In-Reply-To: <308138.patch.d5972ed69f2e@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev> <308138.patch.d5972ed69f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#discussion_r1588652315
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/versions.nix b/pkgs/os-specific/bsd/freebsd/versions.nix
> @@ -0,0 +1,56 @@
> [...]
> +      * `stable/<major>` for stable versions working towards the next minor release
> +      * `main` for the latest development version
> +
> +      Set one with the NIXPKGS_FREEBSD_BRANCH environment variable or by setting `nixpkgs.config.freebsdBranch`.
> +  '';
> +  branches = callPackage ./default-branch.nix {};
> +  exportedAttrSetsNative = lib.flip lib.mapAttrs branches (_: branch: freebsdBranches.${branch} or (badBranchError branch));
> +  exportedAttrSetsCross = lib.flip lib.mapAttrs' branches (

Actually the first ones are not necessarily "native". Rather the whole `*Cross` convention is a stupid relic that only exists because the weird bad GCC bootstrapping. Hopefully these new names, while cryptic, are at least accurate. 
```suggestion
  exportedAttrSetsRegular = lib.flip lib.mapAttrs branches (_: branch: freebsdBranches.${branch} or (badBranchError branch));
  exportedAttrSetsPreLibc = lib.flip lib.mapAttrs' branches (
```

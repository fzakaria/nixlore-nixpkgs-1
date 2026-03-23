From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: `makeScopeWithSplicing`, `generateSplicesForMkScope`
Date: Mon, 23 Mar 2026 20:09:16 +0000
Message-ID: <354198.c4113385099@nixpkgs.nixlore.dev>
In-Reply-To: <354198@nixpkgs.nixlore.dev>
References: <354198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354198#issuecomment-4113385099
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I am aware, there is *some* documentation (see https://nixos.org/manual/nixpkgs/stable/#function-library-lib.customisation.makeScopeWithSplicing-prime), but this is far from ideal.

My main difficulties with splicing right now are:

1. Knowing when to use `makeScope` vs `makeScopeWithSplicing'`.
 
   Should we always prefer `makeScopeWithSplicing'`?
   In theory, from a correctness perspective, there is no problem in doing that. There might be a performance penalty, but I'm not aware of specific numbers.

2. Understanding how to correctly provide `otherSplices` when `generateSplicesForMkScope` doesn't work. That is the case for a package under `pkgs/by-name` (see https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972440161 for an example) or for an out-of-tree package (that is, outside Nixpkgs). 

    I figured out a way to provide the splices, but I'm not sure if this is correct, nor am I sure if it is the best way. What I did was the following:

    ```nix
    {
      lib,
      callPackage,
    }:
    
    let
      tryCallPackage = pkgs: fnOrPath: args:
        if pkgs ? callPackage then
          pkgs.callPackage fnOrPath args
        else
          {};
    
      scopeWithSplicingFn = pkgSet: tryCallPackage pkgSet (
        {
          makeScopeWithSplicing',
          pkgsBuildBuild,
          pkgsBuildHost,
          pkgsBuildTarget,
          pkgsHostHost,
          pkgsHostTarget,
          pkgsTargetTarget,
        }:
        makeScopeWithSplicing' {
          otherSplices = {
            selfBuildBuild = scopeWithSplicingFn pkgsBuildBuild;
            selfBuildHost = scopeWithSplicingFn pkgsBuildHost;
            selfBuildTarget = scopeWithSplicingFn pkgsBuildTarget;
            selfHostHost = scopeWithSplicingFn pkgsHostHost;
            selfHostTarget = scopeWithSplicingFn pkgsHostTarget;
            selfTargetTarget = scopeWithSplicingFn pkgsTargetTarget;
          };
          
          f = self: ...;
        }
      ) {};
      
    in scopeWithSplicingFn { inherit callPackage; };
    ```

    If this is, in fact, correct, we could add a new version (i.e. `makeScopeWithSplicing''`), that would look like the following:

    ```nix
    {
      lib,
      callPackage,
    }:
    
    let 
      makeScopeWithSplicing'' = { callPackage }: f:
        let
          tryCallPackage = pkgSet: fnOrPath: args:
            if pkgSet ? callPackage then
              pkgSet.callPackage fnOrPath args
            else
              {};
              
          scopeWithSplicingFn = pkgSet: tryCallPackage pkgSet (
            {
              makeScopeWithSplicing',
              pkgsBuildBuild,
              pkgsBuildHost,
              pkgsBuildTarget,
              pkgsHostHost,
              pkgsHostTarget,
              pkgsTargetTarget,
            }:
            makeScopeWithSplicing' {
              inherit f;
              otherSplices = {
                selfBuildBuild = scopeWithSplicingFn pkgsBuildBuild;
                selfBuildHost = scopeWithSplicingFn pkgsBuildHost;
                selfBuildTarget = scopeWithSplicingFn pkgsBuildTarget;
                selfHostHost = scopeWithSplicingFn pkgsHostHost;
                selfHostTarget = scopeWithSplicingFn pkgsHostTarget;
                selfTargetTarget = scopeWithSplicingFn pkgsTargetTarget;
              };
            }
          ) {};
          
        in
        scopeWithSplicingFn { inherit callPackage; };
      
    in
    makeScopeWithSplicing'' (self: {
      ...
    })
    ```

    This would make `makeScopeWithSplicing''` much easier to use than `makeScopeWithSplicing'`. I don't think this implementation is good, though. There is room for improvement!

Regarding (2), a possible workaround is to use overlays and then use `generateSplicesForMkScope`, but this makes evals very slow.

I was hoping we could come to an agreement on these issues and provide more up-to-date and easier-to-understand documentation for these functions. Also, providing some examples would be very welcome, IMO.

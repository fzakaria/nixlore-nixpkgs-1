From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Fri, 07 Jun 2024 10:29:16 +0000
Message-ID: <317900.c2154555963@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2154555963
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I get this as output:
```nix
nix run --impure --show-trace --expr 'with import ./. {}; ((julia_110.withPackages) ["Plots"])'
error: builder for '/nix/store/rmjl5q8xxh65w3nlplk73ds11gyb45lh-julia-package-closure.yml.drv' failed with exit code 137;
       last 25 log lines:
       >             push!(orig_pkgs, pkg)
       >             ctx.env.project.deps[name] = uuid
       >             entry = Pkg.Types.manifest_info(ctx.env.manifest, uuid)
       >             orig_pkgs[length(orig_pkgs)] = update_package_add(ctx, pkg, entry, false)
       >         end
       >
       >         global pkgs, deps_map = _resolve(ctx.io, ctx.env, ctx.registries, orig_pkgs, PRESERVE_NONE, ctx.julia_version)
       >     end
       > end
       >
       >
       > open(ENV["out"], "w") do io
       >   for spec in pkgs
       >     println(io, "- name: " * spec.name)
       >     println(io, "  uuid: " * string(spec.uuid))
       >     println(io, "  version: " * string(spec.version))
       >     if endswith(spec.name, "_jll") && haskey(deps_map, spec.uuid)
       >       println(io, "  depends_on: ")
       >       for (dep_name, dep_uuid) in pairs(deps_map[spec.uuid])
       >         println(io, "    \"$(dep_name)\": \"$(dep_uuid)\"")
       >       end
       >     end
       >   end
       > end
       > '
       For full logs, run 'nix log /nix/store/rmjl5q8xxh65w3nlplk73ds11gyb45lh-julia-package-closure.yml.drv'.
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'julia-1.10.4-env'
         whose name attribute is located at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'artifactsNix' of derivation 'julia-1.10.4-env'
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/development/julia-modules/default.nix:181:11:
          180|   inherit minimalRegistry;
          181|   inherit artifactsNix;
             |           ^
          182|   inherit overridesJson;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'julia-artifacts.nix'
         whose name attribute is located at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'julia-artifacts.nix'
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/build-support/trivial-builders/default.nix:68:17:
           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                 ^
           69|         passAsFile = [ "buildCommand" ]

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'dependency-uuid-to-repo.yml'
         whose name attribute is located at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'text' of derivation 'dependency-uuid-to-repo.yml'
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/build-support/trivial-builders/default.nix:103:17:
          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                 ^
          104|         passAsFile = [ "text" ]

       … while calling the 'toJSON' builtin
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/development/julia-modules/default.nix:109:12:
          108|     name = "dependency-uuid-to-repo.yml";
          109|     text = lib.generators.toYAML {} dependencyUuidToRepo;
             |            ^
          110|   };

       … while calling the 'mapAttrs' builtin
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/development/julia-modules/default.nix:106:26:
          105|     if lib.hasAttr info.name packageOverrides then (info // { src = lib.getAttr info.name packageOverrides; }) else info;
          106|   dependencyUuidToRepo = lib.mapAttrs util.repoifyInfo (lib.mapAttrs fillInOverrideSrc dependencyUuidToInfo);
             |                          ^
          107|   dependencyUuidToRepoYaml = writeTextFile {

       … while calling the 'mapAttrs' builtin
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/development/julia-modules/default.nix:106:57:
          105|     if lib.hasAttr info.name packageOverrides then (info // { src = lib.getAttr info.name packageOverrides; }) else info;
          106|   dependencyUuidToRepo = lib.mapAttrs util.repoifyInfo (lib.mapAttrs fillInOverrideSrc dependencyUuidToInfo);
             |                                                         ^
          107|   dependencyUuidToRepoYaml = writeTextFile {

       … while calling the 'import' builtin
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/development/julia-modules/default.nix:103:26:
          102|   # This is also the point where we apply the packageOverrides.
          103|   dependencyUuidToInfo = import dependencies { inherit fetchgit; };
             |                          ^
          104|   fillInOverrideSrc = uuid: info:

       … while realising the context of path '/nix/store/8wdjspzg69qrqwchz9c3216krradn3gv-julia-sources.nix'

       error: 1 dependencies of derivation '/nix/store/q3qczbxxnb57i6k947lq1l9llr4mxg7y-julia-sources.nix.drv' failed to build
```

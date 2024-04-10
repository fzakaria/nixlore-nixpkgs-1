From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration Tests: Enable again for darwin
Date: Wed, 10 Apr 2024 19:50:48 +0000
Message-ID: <303150.c2048324462@nixpkgs.nixlore.dev>
In-Reply-To: <303150@nixpkgs.nixlore.dev>
References: <303150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303150#issuecomment-2048324462
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: this broke ofborg's eval:

```
$ nix-env -qaP --no-name --out-path --arg checkMeta false --argstr path $PWD -f outpaths.nix --show-trace
error:
       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /root/nixpkgs/outpaths.nix:48:12:

           47|   tweak = lib.mapAttrs
           48|     (name: val:
             |            ^
           49|       if name == "recurseForDerivations" then true

       … while evaluating call site

       at /root/nixpkgs/lib/attrsets.nix:1214:43:

         1213|     f:
         1214|     listToAttrs (map (n: nameValuePair n (f n)) names);
             |                                           ^
         1215|

       … while calling anonymous lambda

       at /root/nixpkgs/pkgs/top-level/release-lib.nix:145:6:

          144|   testOnCross = crossSystem: metaPatterns: f: forMatchingSystems metaPatterns
          145|     (system: hydraJob' (f (pkgsForCross crossSystem system)));
             |      ^
          146|

       … while evaluating call site

       at /root/nixpkgs/pkgs/top-level/release-lib.nix:145:14:

          144|   testOnCross = crossSystem: metaPatterns: f: forMatchingSystems metaPatterns
          145|     (system: hydraJob' (f (pkgsForCross crossSystem system)));
             |              ^
          146|

       … while calling 'hydraJob'

       at /root/nixpkgs/lib/customisation.nix:388:14:

          387|   */
          388|   hydraJob = drv:
             |              ^
          389|     let

       … while evaluating the attribute 'outPath'

       at /root/nixpkgs/lib/customisation.nix:404:13:

          403|           value = commonAttrs // {
          404|             outPath = output.outPath;
             |             ^
          405|             drvPath = output.drvPath;

       error: attribute 'out' missing

       at /root/nixpkgs/lib/customisation.nix:401:22:

          400|       makeOutput = outputName:
          401|         let output = drv.${outputName}; in
             |                      ^
          402|         { name = outputName;
```

Revert is in https://github.com/NixOS/nixpkgs/pull/303187

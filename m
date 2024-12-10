From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Tue, 10 Dec 2024 23:35:18 +0000
Message-ID: <282798.c2533222218@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2533222218
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a bug when using the fromToolchainFile which I'm using for my sui flake.

```nix
        toolchain = fenix.packages.${system}.fromToolchainFile {
          file = ./rust-toolchain.toml;
          sha256 = "sha256-3jVIIf5XPnUU1CRaTyAiO0XHVbJl12MSx3eucTXCjtE=";
        };
        suiVersion = (builtins.fromTOML (builtins.readFile ./Cargo.toml)).workspace.package.version;
```


```❌1 ❯ nix build ".#sui-light-client" --show-trace
warning: Git tree '/data/home/poelzi/Projects/sui/sui' is dirty
error:
       … in the condition of the assert statement
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/customisation.nix:365:17:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … from call site
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/make-derivation.nix:570:14:
          569|   };
          570|   validity = checkMeta.assertValidity { inherit meta attrs; };
             |              ^
          571|

       … while calling 'assertValidity'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:501:20:
          500|
          501|   assertValidity = { meta, attrs }: let
             |                    ^
          502|       validity = checkValidity attrs;

       … while evaluating a branch condition
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:504:6:
          503|       inherit (validity) valid;
          504|   in if validity ? handled then validity else validity // {
             |      ^
          505|       # Throw an error if trying to evaluate a non-valid derivation

       … from call site
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:502:18:
          501|   assertValidity = { meta, attrs }: let
          502|       validity = checkValidity attrs;
             |                  ^
          503|       inherit (validity) valid;

       … while calling anonymous lambda
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:400:5:
          399|     in
          400|     attrs:
             |     ^
          401|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … while evaluating a branch condition
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:422:10:
          421|       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
          422|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |          ^
          423|       let toPretty' = toPretty {

       … in the right operand of the AND (&&) operator
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:422:37:
          421|       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
          422|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |                                     ^
          423|       let toPretty' = toPretty {

       … from call site
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:422:40:
          421|       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
          422|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |                                        ^
          423|       let toPretty' = toPretty {

       … while calling 'hasUnsupportedPlatform'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:105:5:
          104|   hasUnsupportedPlatform =
          105|     pkg: !(availableOn hostPlatform pkg);
             |     ^
          106|

       … in the argument of the not operator
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:105:12:
          104|   hasUnsupportedPlatform =
          105|     pkg: !(availableOn hostPlatform pkg);
             |            ^
          106|

       … from call site
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/stdenv/generic/check-meta.nix:105:12:
          104|   hasUnsupportedPlatform =
          105|     pkg: !(availableOn hostPlatform pkg);
             |            ^
          106|

       … while calling 'availableOn'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/meta.nix:289:27:
          288|   */
          289|   availableOn = platform: pkg:
             |                           ^
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&

       … in the left operand of the AND (&&) operator
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/meta.nix:290:80:
          289|   availableOn = platform: pkg:
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
             |                                                                                ^
          291|     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);

       … in the right operand of the OR (||) operator
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/meta.nix:290:28:
          289|   availableOn = platform: pkg:
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
             |                            ^
          291|     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);

       … while calling the 'any' builtin
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/meta.nix:290:31:
          289|   availableOn = platform: pkg:
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
             |                               ^
          291|     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);

       … while evaluating the attribute 'meta.platforms'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/build-support/rust/build-rust-package/default.nix:169:5:
          168|     # default to Rust's platforms
          169|     platforms = lib.intersectLists
             |     ^
          170|       meta.platforms or lib.platforms.all

       … while calling the 'filter' builtin
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/build-support/rust/build-rust-package/default.nix:169:17:
          168|     # default to Rust's platforms
          169|     platforms = lib.intersectLists
             |                 ^
          170|       meta.platforms or lib.platforms.all

       … while evaluating the attribute 'packages.x86_64-linux.fromToolchainFile'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/attrsets.nix:983:20:
          982|     value:
          983|     { inherit name value; };
             |                    ^
          984|

       … from call site
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/attrsets.nix:1247:43:
         1246|     f:
         1247|     listToAttrs (map (n: nameValuePair n (f n)) names);
             |                                           ^
         1248|

       … while calling anonymous lambda
         at /nix/store/ywl7vnfyqz4jy90pdqw4lq31jjqmix70-source/flake.nix:48:30:
           47|
           48|       packages = eachSystem (system: concatMapAttrs
             |                              ^
           49|         (k: v:

       … from call site
         at /nix/store/ywl7vnfyqz4jy90pdqw4lq31jjqmix70-source/flake.nix:48:38:
           47|
           48|       packages = eachSystem (system: concatMapAttrs
             |                                      ^
           49|         (k: v:

       … while calling 'concatMapAttrs'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/attrsets.nix:360:23:
          359|   */
          360|   concatMapAttrs = f: v:
             |                       ^
          361|     foldl' mergeAttrs { }

       … while calling the 'foldl'' builtin
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/attrsets.nix:361:5:
          360|   concatMapAttrs = f: v:
          361|     foldl' mergeAttrs { }
             |     ^
          362|       (attrValues

       … while calling 'mergeAttrs'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/trivial.nix:280:5:
          279|     x:
          280|     y: x // y;
             |     ^
          281|

       … in the right operand of the update (//) operator
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/trivial.nix:280:10:
          279|     x:
          280|     y: x // y;
             |          ^
          281|

       … from call site
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/trivial.nix:280:13:
          279|     x:
          280|     y: x // y;
             |             ^
          281|

       … while calling anonymous lambda
         at /nix/store/ywl7vnfyqz4jy90pdqw4lq31jjqmix70-source/flake.nix:49:13:
           48|       packages = eachSystem (system: concatMapAttrs
           49|         (k: v:
             |             ^
           50|           if isDerivation v then

       … while evaluating a branch condition
         at /nix/store/ywl7vnfyqz4jy90pdqw4lq31jjqmix70-source/flake.nix:50:11:
           49|         (k: v:
           50|           if isDerivation v then
             |           ^
           51|             { ${k} = v; }

       … from call site
         at /nix/store/ywl7vnfyqz4jy90pdqw4lq31jjqmix70-source/flake.nix:50:14:
           49|         (k: v:
           50|           if isDerivation v then
             |              ^
           51|             { ${k} = v; }

       … while calling 'isDerivation'
         at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/lib/attrsets.nix:1282:5:
         1281|   isDerivation =
         1282|     value: value.type or null == "derivation";
             |     ^
         1283|

       … from call site
         at /nix/store/ywl7vnfyqz4jy90pdqw4lq31jjqmix70-source/default.nix:190:5:
          189|     in
          190|     pkgs.vscode-utils.buildVscodeExtension {
             |     ^
          191|       name = "rust-analyzer-${rust-analyzer-rev}";

       error: function 'buildVscodeExtension' called without required argument 'pname'
       at /nix/store/5g0flck1ndrshd0db261jbxaiyflkf4b-source/pkgs/applications/editors/vscode/extensions/vscode-utils.nix:13:5:
           12|   buildVscodeExtension =
           13|     a@{
             |     ^
           14|       pname,

```

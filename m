From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.fileset`: Write down the rationale for not supporting store paths
Date: Tue, 31 Oct 2023 08:08:08 +0000
Message-ID: <264537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264537
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.fileset` does not support filtering of store paths. Rationale for that should be added to the [file set library design decisions](https://github.com/NixOS/nixpkgs/tree/master/lib/fileset#api-design-decisions) so I can link to it in the future.

Note that if you need to filter a `lib.sources` value, that will be supported soon with https://github.com/NixOS/nixpkgs/pull/261732.

Reasons for `lib.fileset` not supporting store paths:
- `lib.fileset` guarantees that it prevents files that aren't selected from being added into the store, such that changing them doesn't cause a rebuild. But if you filter a store path, all those files are already in the store and will always cause a rebuild if changed, no matter if you filter them out afterwards, so it couldn't guarantee the same. The use case is different.
- Store paths are only known at build time, but `lib.fileset` (and `lib.sources`) rely on `builtins.path` to do the filtering, which runs at evaluation time, so using it on store paths would require [IFD](https://nixos.org/manual/nix/unstable/language/import-from-derivation), when it wouldn't be necessary
- Instead, functions for filtering store paths could be much more powerful by using a build-time derivation to do the filtering. And such an interface wouldn't have to be limited to just filtering, it could also rename, add and move paths. In fact you can do this already today, though it's not very pretty:
  ```nix
  runCommand "lib-filtered" {} ''
    cp -r ${pkgs.hello} $out
    chmod +w -R $out
    
    # Remove ./share and rename ./bin/hello
    rm -rf $out/share
    mv $out/bin/{hello,hallo}
  ''
  ```
  Maybe there should just be a simple `pkgs.transformStorePath` to take care of the boilerplate, this is tracked in https://github.com/NixOS/nixpkgs/issues/264541
- `lib.fileset` is made very convenient and safe because it supports Path expression syntax to specify paths to include/exclude, like `unions [ ./foo ./bar ]`. There's no equivalent you could use for store paths with the same properties (using strings "./foo", "./bar" would have to delay checking of file existence and computations on trees to build time to avoid IFD).

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/issues/188301#issuecomment-1786698528_

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264537

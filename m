From: "aabizri" <aabizri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create any project in UnityHub
Date: Wed, 09 Jul 2025 12:47:47 +0000
Message-ID: <419634.c3052547176@nixpkgs.nixlore.dev>
In-Reply-To: <419634@nixpkgs.nixlore.dev>
References: <419634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419634#issuecomment-3052547176
X-GitHub-Login: aabizri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a `nix-shell` invocation like this, where I overlay `nixpkgs` with a `unityhub` whose FHS has an extra package I call `libxml2-fake-old-abi`, which is a symlink to the new `libxml2`.

I also neuter the `GConf` dependency as that's not needed in those Unity versions, and that derivation is broken (requires `2to3` which is gone).
```nix
{
  pkgs ? import <nixpkgs> { overlays = [ (final: prev: {
    gnome2.GConf = final.emptyDirectory;

    unityhub = prev.unityhub.override {
      extraLibs = (unityhubPkgs: [
        (unityhubPkgs.runCommand "libxml2-fake-old-abi" {} ''
          mkdir -p "$out/lib"
          ln -s "${unityhubPkgs.lib.getLib unityhubPkgs.libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
        '')]);
    };
  })]; },
}:
  pkgs.mkShell {
    # nativeBuildInputs is usually what you want -- tools you need to run
    nativeBuildInputs = with pkgs.buildPackages; [ unityhub unityhub.fhsEnv ];
  }
```
Then, I run my editor of choice like this:
```
LD_LIBRARY_PATH=/usr/lib unityhub-fhs-env ~/Unity/Hub/Editor/6000.1.9f1/Editor/Unity -projectpath .
```

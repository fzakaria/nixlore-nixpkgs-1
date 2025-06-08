From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 12:53:56 +0000
Message-ID: <414242.c2954056352@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2954056352
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, what is this loop even for? @janvogt and I did some investigation.

In the previous version of `with-packages-wrapper.nix`, the glob-based `ln` call was totally broken:

https://github.com/NixOS/nixpkgs/blob/c742ae7908a82c9bf23ce27bfca92a00e9bcd541/pkgs/development/haskell-modules/with-packages-wrapper.nix#L162-L164

For boot libraries, the glob expands to an empty set and then it effectively performs `ln -s $dynamicLinksDir`, dropping a useless symlink in CWD. This made us wonder if this loop is doing anything. We tried ripping the newer `find`-using version of the loop out of commit ee76f43023a62868c3e08ecf691ce2193d151c23:

https://github.com/NixOS/nixpkgs/blob/ee76f43023a62868c3e08ecf691ce2193d151c23/pkgs/development/haskell-modules/with-packages-wrapper.nix#L162-L164

We then set up a dev shell using `microlens` (as a small pure non-boot package):
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs = inputs: {
    devShells.aarch64-darwin.default =
      let pkgs = inputs.nixpkgs.legacyPackages.aarch64-darwin;
      in
      pkgs.mkShell {
        buildInputs =
          [
            (pkgs.haskellPackages.ghcWithPackages(p: [p.microlens]))
          ];
      };
  };
}
```

Built a simple microlens-using program using dynamic linking:
```
bash-5.2$ cat Foo.hs
import Lens.Micro

main :: IO ()
main = do
  putStrLn $ ("Hello", "world") ^. _2
bash-5.2$ ghc -dynamic --make Foo.hs
[1 of 2] Compiling Main             ( Foo.hs, Foo.o )
[2 of 2] Linking Foo
bash-5.2$ ./Foo 
world
bash-5.2$ otool -L Foo
Foo:
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
	@rpath/libHSmicrolens-0.4.13.1-C76XfAjHdoJyBlOAYv3pq-ghc9.8.4.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSbase-4.19.2.0-1c10-ghc9.8.4.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSghc-prim-0.11.0-106b-ghc9.8.4.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSrts-1.0.2-ghc9.8.4.dylib (compatibility version 0.0.0, current version 0.0.0)
```

So it's found `libHSmicrolens` and runs correctly. What was the original reason for this symlink wrangling?

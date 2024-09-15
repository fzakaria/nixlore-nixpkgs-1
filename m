From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: fetch-deps permission denied when moving into Nix store
Date: Sun, 15 Sep 2024 15:50:33 +0000
Message-ID: <342007.c2351649842@nixpkgs.nixlore.dev>
In-Reply-To: <342007@nixpkgs.nixlore.dev>
References: <342007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342007#issuecomment-2351649842
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sort-of fixed by #336824, but you have to explicitly pass in the output path, e.g. `./result nix/deps.nix`.

```
          defaultDepsFile =
            # Wire in the depsFile such that running the script with no args
            # runs it agains the correct deps file by default.
            # Note that toString is necessary here as it results in the path at
            # eval time (i.e. to the file in your local Nixpkgs checkout) rather
            # than the Nix store path of the path after it's been imported.
            if lib.isPath nugetDeps && !lib.isStorePath nugetDeps then
              toString nugetDeps
            else
              ''$(mktemp -t "${finalAttrs.pname or finalPackage.name}-deps-XXXXXX.nix")'';
```

In a flake, everything is evaluated from the store, so `nugetDeps` is e.g. `/nix/store/5hxbzwsgzjp0z6z7ff2g9b4r16pffr3d-source/nix/deps.nix`.  The code above is supposed to take care of that, but apparently `lib.isStorePath` only returns true for paths whose immediate parent is the store directory (so like `/nix/store/a`, but not `/nix/store/a/b`).

I'd love this to find the output path properly with flakes, but I'm not sure that's possible if you're evaluating something immutable.  I went looking for discussion of this in relation to `updateScript`, since it would have the same problem, and the only thing I found was: https://discourse.nixos.org/t/how-can-i-run-the-updatescript-of-personal-packages/25274/2.  They ended up using `flake-compat`, which might be the only way...

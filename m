From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Thu, 28 Nov 2024 22:19:31 +0000
Message-ID: <359984.c2506809315@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#issuecomment-2506809315
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One aspect of this API I'm not particularly keen on, is that it pushes users towards shoving additional data into the parameters attrset, which isn't forwards-compatible: it will break if new parameters are added.

We can make extra data for `recurseIntoDirectory` use a specific parameter instead, but
- this can't be enforced, as long as the function silently ignores unknown parameters, and ;
- from an ergonomics perspective it is somewhat... awkwards:
```nix
packagesFromDirectoryRecursive {
  inherit (pkgs) callPackage;
  directory = ./packages-from-directory/scope;

  extraArgs = { inherit (pkgs) newScope; };
  recurseIntoDirectory = f: { extraArgs, ... }@args:
    lib.recurseIntoAttrs (lib.makeScope extraArgs.newScope (self:
      f (args // {
        inherit (self) callPackage;
        extraArgs = { inherit (self) newScope; };
      })
    ));
}
```
vs.
```nix
packagesFromDirectoryRecursive {
  inherit (pkgs) callPackage newScope;
  directory = ./packages-from-directory/scope;

  recurseIntoDirectory = f: { newScope, ... }@args:
    lib.recurseIntoAttrs (lib.makeScope newScope (self:
      f (args // {
        inherit (self) callPackage newScope;
      })
    ));
}
```

PS: Alternatively, we could commit to never using `newScope` as a parameter in `packagesFromDirectoryRecursive` itself, so as to get better ergonomics in that common usecase, while directing users to use an `extraArgs` parameter for additional data.

I think that would be my prefered option, assuming we stop accepting unknown parameters; otherwise, the example will teach users they can put arbitrary data directly in the function arguments, which isn't forward-compatible.

It also aligns well with [the proposal] to make this `recurseIntoDirectory` function the default when `newScope` is provided.

[the proposal]: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1864813612

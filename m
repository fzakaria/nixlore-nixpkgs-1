From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Sat, 20 Sep 2025 01:09:38 +0000
Message-ID: <404946.c3314341207@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3314341207
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.override` issue is derivative of `callPackage,makeScope{,WithSplicing}` being [an unsatisfactory dependency injection system](https://discourse.nixos.org/t/im-not-convinced-flake-inputs-should-exist/50636/29?u=sergek).

It is this the sporadic attempts at addressing various aspects of this one task that lead to us simultaneously maintaining:

- a) `__splicedPackages`,
- b) deps sorting in `mkDerivation`,
  1. `mkDerivation { nativeBuildInputs = [ foo ]; buildInputs = [ foo ] /* these are different foo:s */ }`
- c) `pythonPackagesExtensions` (now also `_cuda`),
  1. `pkgs != cudaPackages_XX_Y.pkgs` 
- d) `.override { foo = foo_1_2_3; }`s in `{all,python}-packages.nix`,
- e) `.override { electron_34 = electron_36; }`s in `configuration.nix`,
- f) `{ pkgs, protobuf, ... }: buildPythonPackage { nativeBuildInputs = [ pkgs.protobuf ]; dependencies = [ protobuf ] /* are different protobufs */ }`,


Option 3, a workaround for the auto-calling system, would address (d,e) for auto-called packages, but ultimately means adding one more hack to the pile and still not solving the problem. Admittedly, this would be an improvement over current state of affairs. Can we introduce the hack, but commit to removing it in a year? In four years? Pinky promise?

Long-term there's no way around refactoring `callPackage`. I couldn't think of a good design, but my first intuition was that instead of `Constructor : Lambda | { __functor: Lambda, __functionArgs: Map Str Bool }` and instead of the "continuation function" `newScope`, we need to introduce, respectively, something like `Constructor : { __functor: Lambda, inputs: Map Str { tag: Toplevel | Python | ..., platforms: BuildHost | HostTarget | ...  } }` and a structure that "remembers" (as `newScope` remembers the edge "up") enough about the scopes dag to skip `pkgs.python3Packages.protobuf` and reach `pkgs.protobuf` based on requested "tags". The notion of "tags" is probably already a mistake. In avoiding "tags", a conversation is to be had about why neither "absolute" nor "relative" paths are appropriate (absolute paths fail `pkgs.python3XXPackages`, and relative paths fail in out-of-tree projects deriving a subscope from anywhere deeper than `pkgs`). I cannot think of any prior art references, but this was lying around: https://nextcloud.someonex.net/s/b9LZYb6HSQi48yB.

> If default.nix is missing ... `{ callPackage }: callPackage ./package.nix { }` @rhendric 

I believe in this case it is the wrapper's `.override` function that will be left in the passthru, whose `__functionArgs` only include `callPackage` (etc. for `foo_1_2_3`), unlike `__functionArgs` of the innermost constructor?

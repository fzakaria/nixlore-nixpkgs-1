From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sat, 27 Apr 2024 05:14:32 +0000
Message-ID: <293498.rc1581733869@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531436723@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531436723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1581733869
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenvNoCC.mkDerivation (args // {
> +  dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
> +  dontPatch = args.dontPatch or true;
> +  dontConfigure = args.dontConfigure or true;
> +  dontBuild = args.dontBuild or true;
> +  dontStrip = args.dontStrip or true;
> +  dontFixup = args.dontFixup or true;
> +  dontCheck = args.dontCheck or true;

@afh This comment slipped out of my radar. Thank you for your patience.

> For some reason I thought both existed, @ShamrockLee. Grep'ing through the packages around 80 use `dontCheck` (likely including some false positives). Is this something that could and should be cleaned up too at some point?

After some keyword searching inside VSCode, it seems most of the `dontCheck` uses refer to a [Haskell trivial helper](https://nixos.org/manual/nixpkgs/unstable/#haskell-trivial-helpers) (function) [`haskell.lib.compose.dontCheck`](https://github.com/NixOS/nixpkgs/blob/2cd70794de65b35a6e4d5e37afa3c0c2eaba097e/pkgs/development/haskell-modules/lib/compose.nix#L107-L110), which takes a derivation and returns one with `{ doCheck = false; }` overriding.

Searching with `dontCheck =` returns only 7 matches. Two of which is the definition of `haskell.lib.compose.dontCheck`, and the other 5 are Python packages. Since [`pkgs/development/interpreters/python/mk-python-derivation.nix`](https://github.com/NixOS/nixpkgs/blob/2cd70794de65b35a6e4d5e37afa3c0c2eaba097e/pkgs/development/interpreters/python/mk-python-derivation.nix) doesn't provide such implementation, they are likely mistakes.

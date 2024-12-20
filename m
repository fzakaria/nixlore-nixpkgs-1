From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.15 -> 51.17
Date: Fri, 20 Dec 2024 09:11:04 +0000
Message-ID: <365397.c2556579500@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397#issuecomment-2556579500
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to apply the override, but got the following error:
```nix
nix-repl> :b outputs.legacyPackages.x86_64-linux.bottles.override {removeWarningPopup=true;}
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:1:1:
            1| outputs.legacyPackages.x86_64-linux.bottles.override {removeWarningPopup=true;}
             | ^

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/ajgwd8zc85bg1agzp4b48j7p8jk650z9-source/lib/customisation.nix:144:43:
          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          145|       # Change the result of the function call by applying g to it

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'removeWarningPopup'
       at /nix/store/ajgwd8zc85bg1agzp4b48j7p8jk650z9-source/pkgs/by-name/bo/bottles/package.nix:1:1:
            1| {
             | ^
            2|   buildFHSEnv,

nix-repl>
```

Problem here is, you defined the override only in the unwrapped package, not the wrapper..
This is not immediately an issue, `pkgs.bottles.override {bottles-unwrapped = pkgs.bottles-unwrapped.override {removeWarningPopup=true;}; }` technically *works*, but not sure this is the intended application of this option here.

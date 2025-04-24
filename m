From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Thu, 24 Apr 2025 12:40:49 +0000
Message-ID: <400351.c2827478701@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827478701
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the basic idea, which is to make sure that no references to those package sets can sneak into other nixpkgs code. In the best case, all the remaining package sets like pkgsStatic etc. would also be variants. But I guess they are currently referenced in nixpkgs, so that won't work. And also, the breaking change would be much bigger.

But that still doesn't convince me, that adding those variants like `pkgsLLVMLibc` or `pkgsBolt` etc. is a good idea. We will quickly end up with a `pkgsXXX` variant of every available config option.

I think we are conflating two issues here:
- Top-level package sets make it possible to create a combination of various config options. `pkgsExtraHardening` or `pkgsStatic`, for example. Nobody would expect users to set those up manually, not everyone needs to know about all the different flags that go in there.
- Top-level package sets provide better UX than config options.

We should only add package sets for the first reason, not "for better UX". Maybe we can think about better UX separately.

Why is passing those via system on the command line so hard?

OK, I tried it. I need:
- `pkgsBolt`: `nix-build --arg crossSystem '{ system="x86_64-linux"; useBolt=true; }' -A hello`
- `pkgsLLVM`: `nix-build --arg crossSystem '{ system="x86_64-linux"; useLLVM=true; linker="lld"; }' -A hello`

Really annoying that I have to pass my own system as well. Doing `nix-build -A pkgsBolt.hello`... is so much easier.

Maybe we can introduce some kind of attribute-based-config system for CLI UX? I'm thinking of doing something like:
```
nix-build -A <something>.useLLVM.withLLD.pkgs.hello
nix-build -A <something>.useBolt.pkgs.hello
```
Where:
- We use a prefix (not sure about the name, `<something>` here) to avoid calling nixpkgsFun before we need to - and also to keep the packages namespace clean.
- Config options are exposed as attributes where sensible.
- `pkgs` actually calls `nixpkgsFun`, thus "ends" the configuration part.

This way, we have better UX, but don't need to add package sets all the time. Maybe we can also do shortcuts like `nix-build -A <something>.static.pkgs.hello`, where `static` would be a collection of different options.

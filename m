From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.13.8 -> 3.16.4
Date: Thu, 21 Dec 2023 10:35:01 +0000
Message-ID: <275522.c1866023285@nixpkgs.nixlore.dev>
In-Reply-To: <275522@nixpkgs.nixlore.dev>
References: <275522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275522#issuecomment-1866023285
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 275522` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 6 packages failed to build:
> > 4 packages built:
> > 
> > Flutter works for me. But I guess these applications need an update or something.. I'll try to find fixes
> 
> Don't really know how, but maybe we can pin them to the old flutter version to wait for their update, which could take a while?

Yeah I agree. I managed to successfully build firmware updater after changing hashes and fluffychat after updating it. But we probably shouldn't do that just to update flutter.

If the corresponding maintainers want they can update to the new flutter version(which not necessary every package supports yet)


I guess it will look like this?

default.nix

```nix
...
in
{
  inherit wrapFlutter;
  v3_16_4 = mkFlutter { ... };
  v3_13_8 = mkFlutter { ... };
}
```

all-packages.nix

```nix
  flutterPackages =
    recurseIntoAttrs (callPackage ../development/compilers/flutter { });
  flutter-unwrapped = flutterPackages.v3_16_4;
  flutter = flutterPackages.wrapFlutter flutter-unwrapped;
  flutter-3_13_8 = flutterPackages.wrapFlutter flutterPackages.v3_13_8;
```

not sure what to do about changes in the patches between versions, though.

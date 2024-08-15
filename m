From: "yelite" <yelite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Thu, 15 Aug 2024 19:53:47 +0000
Message-ID: <327836.c2292084100@nixpkgs.nixlore.dev>
In-Reply-To: <327836@nixpkgs.nixlore.dev>
References: <327836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327836#issuecomment-2292084100
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note on how I workaround this, in case it's helpful for people who reach here. 

I am able to build my system with the latest unstable with `swift` replaced by the `swift` from `2e92235aa591abc613504fde2546d6f78b18c0cd` (the previous commit of the first failed build of swift.aarch64-darwin https://hydra.nixos.org/build/262793523). In my setup `swift` is only used by `mpv` so YMMV.

```nix
(final: prev: let
  pkgsDarwin= import darwin-nixpkgs {inherit (prev) system;};
in
  prev.lib.optionalAttrs prev.stdenv.hostPlatform.isDarwin {
    inherit (pkgsDarwin) swift;
  })
```
where 
```
    darwin-nixpkgs.url = "github:nixos/nixpkgs?rev=2e92235aa591abc613504fde2546d6f78b18c0cd";
```
in flake.inputs.

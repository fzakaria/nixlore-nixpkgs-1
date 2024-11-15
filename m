From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lilv`: `lilvmm.hpp` not including `lilv.h`
Date: Fri, 15 Nov 2024 05:02:04 +0000
Message-ID: <356061.c2477966493@nixpkgs.nixlore.dev>
In-Reply-To: <356061@nixpkgs.nixlore.dev>
References: <356061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356061#issuecomment-2477966493
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/lilv/package.nix#L23

It does not output `include` files. Maybe you should try delete this line and overlay package like this.

```
    let
      system = "x86_64-linux";
      lilv-overlays = final: prev: {
        lilv = prev.callPackage ./lilv/package.nix { };
      };
      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          lilv-overlays
        ];
      };
    in
```

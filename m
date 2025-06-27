From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change xserver package
Date: Fri, 27 Jun 2025 16:01:19 +0000
Message-ID: <419940.c3013547643@nixpkgs.nixlore.dev>
In-Reply-To: <419940@nixpkgs.nixlore.dev>
References: <419940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419940#issuecomment-3013547643
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now it'd be possible to do an overlay and perfectly suitable for testing.

```nix
final: prev: {
  xorg = myXLibreAttrsetWithAllTheStuff;
}
```

A short snippet of all the stuff that's pulled from the `xorg` attrset:
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/x11/xserver.nix#L21-L46
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/x11/xserver.nix#L834-L848

This also allows for rebuilding everything else that uses original xorg stuff against your new package if that's what you're going for.

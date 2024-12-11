From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Wed, 11 Dec 2024 20:29:06 +0000
Message-ID: <360320.c2537065930@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2537065930
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a problem overriding sbcl locally and I have a feeling it might come from the way we do management of lisp packages:

```
$ nix-build --expr 'let p = import ./. { overlays = [ overlay ]; } ; overlay = self: super: { sbcl = super.sbcl.overrideAttrs { doCheck = false; }; } ; in p.stumpwm'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error:
       … while evaluating the attribute 'stumpwm'
         at /Users/user/nobackup/nixpkgs/pkgs/top-level/all-packages.nix:15653:3:
        15652|
        15653|   stumpwm = sbclPackages.stumpwm;
             |   ^
        15654|

       … in the left operand of the update (//) operator
         at /Users/user/nobackup/nixpkgs/lib/attrsets.nix:2075:11:
         2074|     attrs:
         2075|     attrs // { recurseForDerivations = true; };
             |           ^
         2076|

       error: attribute 'pkgs' missing
       at /Users/user/nobackup/nixpkgs/pkgs/top-level/all-packages.nix:11385:35:
        11384|
        11385|   sbclPackages = recurseIntoAttrs sbcl.pkgs;
             |                                   ^
        11386|
       Did you mean args?
```

I don't know about the `sbcl.pkgs` stuff but it looks like it doesn't survive an `.overrideAttrs`? This feels like a pretty standard use case we would want to support, right? @Uthar do you know more about this?

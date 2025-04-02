From: "spott" <spott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Wed, 02 Apr 2025 18:20:50 +0000
Message-ID: <279552.c2773363718@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-2773363718
X-GitHub-Login: spott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It tries to rebuild the binary while it's already built because of how the Makefile is set up.

From [the makefile](https://github.com/Klipper3d/klipper/blob/master/src/avr/Makefile), it isn't trying to rebuild the binary (necessarily), but copy the object (keeping only a few sections) in a specific format.

Still needs read-write access though.

> for me does not work with rp2040 chips

That is because of this:

```
supportedArches = [
    "avr"
    "stm32"
    "lpc176x"
  ];
```

In klipper-flash.  klipper supports rp2040, but the Klipper-flash derivation doesn't.  Probably just because it hasn't been updated.

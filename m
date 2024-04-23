From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: 4.0.0 -> 4.0.1
Date: Tue, 23 Apr 2024 22:06:44 +0000
Message-ID: <305800.c2073552924@nixpkgs.nixlore.dev>
In-Reply-To: <305800@nixpkgs.nixlore.dev>
References: <305800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305800#issuecomment-2073552924
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should this be backported to nixos-unstable?
> 
> How else would i get my evolution working again in unstable? (Serious question from a beginner)

Disable tests by setting

```
    nixpkgs.overlays = [
      (_final: prev: {
        spamassassin = prev.spamassassin.overrideAttrs (_old: {
          doCheck = false;
        });
      })
    ];
```

in `/etc/nixos/configuration.nix`.

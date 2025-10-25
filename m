From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-graphics: init at 0.15.1
Date: Sat, 25 Oct 2025 15:53:07 +0000
Message-ID: <407258.c3446857785@nixpkgs.nixlore.dev>
In-Reply-To: <407258@nixpkgs.nixlore.dev>
References: <407258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407258#issuecomment-3446857785
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @r-vdp, thanks for reaching out. Given the current track record of alacritty-graphics and how closely it follows upstream I don't see that much value in two separate derivations.

While I agree that there is not guarantee that the fork won't introduce different features, I think it's reasonable to create a separate derivation when that happens.

I'm happy to become a maintainer for the alacritty-graphics variant if you and the other maintainers will have me, e.g.:

```
    alacritty-graphics = (callPackage ../by-name/al/alacritty/package.nix { withGraphics = true; }) // {
      meta.maintainers = [ lib.maintainers.afh ];
    };
```

What's your take on this? :)

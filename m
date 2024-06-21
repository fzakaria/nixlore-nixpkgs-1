From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi plugins and rofi-wayland
Date: Fri, 21 Jun 2024 04:13:57 +0000
Message-ID: <265122.c2181967686@nixpkgs.nixlore.dev>
In-Reply-To: <265122@nixpkgs.nixlore.dev>
References: <265122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265122#issuecomment-2181967686
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having same issue with rofimoji, download it with `nixpkgs -p rofimoji` and then it uses XWayland version... I install it via home manager plugins thingy and it no worky it just can't find it :/

Work around does work though :)
```nix
nixpkgs.overlays = [(final: prev: {
    rofimoji = prev.rofimoji.override { rofi = prev.rofi-wayland; };
  })];
```
The package seems to have a `supportWayland` flag imo it should be disabled by default and when enabled install rofi-wayland instead? Right now that just enables/disables clipboard stuff that isn't the issue. I am really shocked this is a issue with how common rofi is of a program

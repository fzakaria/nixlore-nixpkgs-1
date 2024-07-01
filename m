From: "sdaqo" <sdaqo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Temporary ABI incompatibility between plugins built for upstream rofi and rofi-wayland
Date: Mon, 01 Jul 2024 12:46:49 +0000
Message-ID: <298539.c2200052474@nixpkgs.nixlore.dev>
In-Reply-To: <298539@nixpkgs.nixlore.dev>
References: <298539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298539#issuecomment-2200052474
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related (?): I get a collision error when using any plugin
```
> error: collision between `/nix/store/yi64...-rofi-1.7.5+wayland3/bin/rofi' and `/nix/store/sr361...-rofi-1.7.5+wayland3/bin/rofi'
```

```nix
pkgs.rofi-wayland.override { plugins = [pkgs.rofi-calc]; };
```

Tried with override:
```nix
(final: prev: {
    rofi-calc = prev.rofi-calc.override {rofi-unwrapped = prev.rofi-wayland-unwrapped;};
})
```

Should I open a separate Issue for this?

From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi plugins and rofi-wayland
Date: Fri, 03 Nov 2023 01:28:13 +0000
Message-ID: <265122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265122
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

menu application `rofi` has a dozen plugins on nixpkgs, but using Wayland port `rofi-wayland` package instead the plugins appear not to work yet.

as per https://discourse.nixos.org/t/rofi-on-wayland-and-plugins/17354, a workaround that may work is this:

```
nixpkgs.overlays = [(final: prev: {
  rofi-calc = prev.rofi-calc.override { rofi-unwrapped = prev.rofi-wayland-unwrapped; };
})];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265122

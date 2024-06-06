From: "BhasherBEL" <BhasherBEL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Thu, 06 Jun 2024 20:35:51 +0000
Message-ID: <315827.c2153364015@nixpkgs.nixlore.dev>
In-Reply-To: <315827@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#issuecomment-2153364015
X-GitHub-Login: BhasherBEL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a particular reason for which this change isn't flagged with a `lib.mkDefault`? In my configuration, I set it to `true` (without `mkForce` or `mkDefault`) but it now has conflicting definitions since the last update.

```nix
error: The option `xdg.portal.wlr.enable' has conflicting definition values:
- In `/nix/store/aacfsg6r005hi7gna3s1vlpzrg5v5264-source/hosts/shared/pc/hyprland.nix': true
- In `/nix/store/8s55w0927lh3mdbkxf434zb0c5hqsz8z-source/nixos/modules/programs/wayland/hyprland.nix': false
Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Thu, 15 Jan 2026 08:27:51 +0000
Message-ID: <420002.c3753521755@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#issuecomment-3753521755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with the following Nix expression to avoid the prolonged rebuild of the .NET framework on the `master` branch:

```nix
(builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable").legacyPackages.${builtins.currentSystem}.callPackage
  (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/420002/merge").legacyPackages.${builtins.currentSystem}.vintagestory.override
  { }
```

I saw the login screen after it finish loading the shades and heard the background music and keyboard sound effect. The Fcitx5 input method framework doesn't work, though. (This is not a regression, as it also happens on the `nixos-unstable` branch.)

I'm testing on my x86_64-linux NixOS laptop and the GNOME desktop environment / Wayland compositor.

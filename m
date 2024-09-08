From: "quantum9Innovation" <quantum9Innovation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zettlr does not respect `NIXOS_OZONE_WL`
Date: Sun, 08 Sep 2024 03:24:03 +0000
Message-ID: <340432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340432
X-GitHub-Login: quantum9Innovation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/6f6c45b5134a8ee2e465164811e451dcb5ad86e3/pkgs/applications/misc/zettlr/generic.nix

Since Zettlr is an Electron app, it needs to be run with certain command-line arguments on Wayland (specifically `--ozone-platform-hint=auto`). In NixOS, setting the `NIXOS_OZONE_WL` environment variable to `1` should automatically tell packages to use this command-line argument, but this requires integrating it into the package file (see https://github.com/NixOS/nixpkgs/blob/6f6c45b5134a8ee2e465164811e451dcb5ad86e3/pkgs/applications/networking/browsers/brave/make-brave.nix#L188) for an example. The Zettlr package does not currently do this, which results in pixelated and glitchy graphics on Wayland unless it is manually run with the correct command-line arguments. This should be a pretty simple fix, as it has been implemented before for many other Electron apps by creating a binary wrapper.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340432

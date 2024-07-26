From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire has a huge build-time closure
Date: Fri, 26 Jul 2024 19:35:53 +0000
Message-ID: <330250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330250
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The other day I was building ffmpeg on staging and was astonished how long the chain in nix-output-monitor was for pipewire. As it turns out, its dependence on `ffado` pulls in GTK aswell as QT5.

Additionally, it pulls in ffmpeg where the dependency cycle needs to be broken via `ffmpeg-headless`. I think I'd like to enable pipewire support in ffmpeg-headless. (See also https://github.com/NixOS/nixpkgs/issues/288911.)

I believe ModemManager had a sizable chain too but I couldn't verify that.

Does `pipewire` really need these features by default?  
Would it be possible to strip down the `pipewire` package (as in: the one linked against by others) to a minimum and use a fully featured one at runtime?  
IOW: Does the pipewire library require the optional features to be present at compile-time in order to make use of the optional features at runtime?

We might also look into whether ffado (FireWire audio support, yes *FireWire*) really needs to ship a GUI by default. 

## Technical details

c00d587b1a1afbf200b1d8f0b0e4ba9deb1c7f0e

cc @K900 @Kranzes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330250

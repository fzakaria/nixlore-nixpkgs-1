From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: improve networking.wireless.enable description, if possible
Date: Sat, 09 Nov 2024 03:48:45 +0000
Message-ID: <354678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354678
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Having just run afoul of #110736 myself, I was wondering if it might be possible to improve the documentation at https://search.nixos.org/options?show=networking.wireless.enable to include what I'd consider critical information regarding setting either ```wireless.userControlled.enable = true```, declaring something in ```wireless.networks``` or I'm guessing even just declaring ```networking.wireless.extraConfig``` with any kind of content to avoid the rather unfortunate experience of wpa_supplicant.service breaking and your system rebuild failing because you thought it might be as simple as specifying ```networking.wireless.enable = true``` and calling it a day.

## Proposal

Looking at mkEnableOption in https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix, I don't think it allows specifying any description, so I'm not even sure if proposing to provide some useful additional information about the above options is even a possibility.

I would even suggest that this option, again, if possible, should probably throw an exception at evaluation time if declared by itself with none of the other requisite options defined.  Or maybe even choose the default of ```wireless.userControlled.enable = true``` if nothing else is defined in the module itself to avoid all of this entirely.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354678

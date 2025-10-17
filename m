From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 17 Oct 2025 21:47:42 +0000
Message-ID: <406725.c3417354265@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3417354265
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like they use flutter and I can't find documentation for buildFlutterApplication but I can try to figure something out!

I got building and running fairly easily  once I switched to using `buildFlutterApplication`. See diff from this commit:

- 352e20e8748ccb4d84fcbf1f4afc57e9816c65e3

https://github.com/user-attachments/assets/de253977-4044-49f7-83e3-81934ad4c46f

I originally went down the wrabbit hole that is NordVPN's build/packaging pipeline for multi architectures/distros, where they use `nfpm`, `rps`, `gui/scripts/build_application.sh`, then using `patchShebangs` fixing their build scripts. It was such a rube goldberg setup, and made me really appreciate nixpkgs' approach to macro over the basic source build system like `buildFlutterApplication` or `buildGoModule`. About the only thing different I think upstream does is alter some flags for debug-info symbols for release builds, so I'm not sure what the nixpkg stance is on this:

- https://github.com/NordSecurity/nordvpn-linux/blob/84d6668db19105aa50be23f24cadd62da6eff995/gui/scripts/build_application.sh#L39-L43

I think this patch could be made more idiomatic by either spinning out src or gui into separate nix files, so that it's still simple to use override stuff like `src` attributes. I've seen for some other similar flutter and gui app patterns in nixpkgs:

https://github.com/NixOS/nixpkgs/blob/c231242f00f120aa8523290fbfdbfdadd3818c66/pkgs/by-name/mu/multipass/gui.nix#L20

https://github.com/NixOS/nixpkgs/blob/faa5de48201f6158e8a7898b181beac4c82e1439/pkgs/by-name/ru/rustdesk-flutter/package.nix#L66

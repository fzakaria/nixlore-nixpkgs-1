From: "bonds" <bonds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: vudials
Date: Sun, 28 Jul 2024 00:20:41 +0000
Message-ID: <330540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330540
X-GitHub-Login: bonds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

This is a python based API server and web configuration frontend for VU dials. VU dials can display custom metrics, like CPU usage, using a physical indicator moving in front of a customizable e-ink background.

I think it needs to be packaged as a nixos service, so a nixos user can specify something like:

````
services.vudials.enable = true;
````

in their configuration.nix and it will run at startup!

The server needs the right udev rules to access the USB device, here's what I did:

````
services.udev.extraRules = ''
  KERNEL=="ttyUSB[0-9]", MODE="0666"
'';
````

That may not be needed if this is running as root though...

More on running the server:

https://github.com/SasaKaranovic/VU-Server/blob/master/Running_from_source_on_linux.md

You configure the server using its web frontend at:

````
http://localhost:5340/
````

A file is created called ````vudials.db```` to store the state of the service between runs, so that may need to be refactored out to be stored in the right place for nixos, I would guess.

**Metadata**

* homepage URL: https://vudials.com/
* source URL: https://github.com/SasaKaranovic/VU-Server
* license: unspecified
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330540

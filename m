From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Sun, 18 Aug 2024 21:03:33 +0000
Message-ID: <335545.c2295389406@nixpkgs.nixlore.dev>
In-Reply-To: <335545@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#issuecomment-2295389406
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I packaged streamcomtroller here: https://github.com/nixpkgs-friendly/nixpkgs-friendly-overlay/tree/master/pkgs%2Fmisc%2Fstream-controller

Looks great! Some thoughts:

1. Regarding the `buildPythonApplication` approach: I determined that the extra work required (custom `setup.py`, patching relative paths appeared to source code to absolute paths) is too much work so I didn't go that way. We can probably request/contribute upstream to maintain a way to do python packaging (`setup.py` or poetry) so we don't need to make too many custom change in nixpkgs.
2. I didn't bother with plugins because they seems to work when the app install them to `$HOME/.var/app/com.core447.StreamController/`. Let's do nix-managed plugins in a follow-up PR? It might not be appropriate to include every single plugin in nixpkgs, but we can add a parameter to `streamcontroller` derivation to let user specify which plugin to install (similar to how vscode extensions are managed)

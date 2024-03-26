From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 10:32:54 +0000
Message-ID: <269518.r1959960938@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#pullrequestreview-1959960938
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems to work, at least the GUI. I haven't tested the actual functionality.

As @rgri said, please add a NixOS module that adds this to system packages and udev packages so people can just write `programs.mouse-actions-gui.enable = true;`. Take a look at nixos/modules/programs/dmrconfig.nix for what I'm thinking of.

(Also personally, especially if there's multiple build systems involved instead of mkDerivation wrappers like buildNpmPackage I would just use mkDerivation and add the necessary cargo and npm hooks manually, that composes better. Then you can also use finalAttrs. Just a suggestion, keep it like this if you want to.)

Result of `nixpkgs-review pr 269518` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mouse-actions-gui

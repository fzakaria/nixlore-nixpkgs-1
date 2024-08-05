From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's udevadm fails in extra-utils
Date: Mon, 05 Aug 2024 10:37:10 +0000
Message-ID: <331907.c2268752836@nixpkgs.nixlore.dev>
In-Reply-To: <331907@nixpkgs.nixlore.dev>
References: <331907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331907#issuecomment-2268752836
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide some more context on what you're trying to do and what NixOS option you set?

I assume you're talking about the `extraUtils` in  `nixos/modules/system/boot/stage-1.nix`, but that's a derivation providing some additional utilities to be present in the stage1. It's not executed in stage1 itself, but during the build, and invoking `udevadm` in there cannot work (as the build is sandboxed).

But maybe I'm mis-guessing things, so please provide some context on what you're trying accomplish (the bigger picture), and how (config).

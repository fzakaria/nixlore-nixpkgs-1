From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 15:44:50 +0000
Message-ID: <350030.c2425053348@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425053348
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is thrown from here in the current main, you can't build a nixos configuration with the latest unstable and main:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L102

But this change is pretty old, something more recent just got rid of `/bin/sh` from the point it checks these udev rules.

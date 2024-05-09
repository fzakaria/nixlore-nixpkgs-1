From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BlackBox Terminal doesn't seems to support Sixel
Date: Thu, 09 May 2024 06:09:42 +0000
Message-ID: <310193.c2102007788@nixpkgs.nixlore.dev>
In-Reply-To: <310193@nixpkgs.nixlore.dev>
References: <310193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310193#issuecomment-2102007788
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, seems I was incorrect about the current status,
VTE can be built [with sixel support](https://github.com/GNOME/vte/blob/f9ca107adf18b58fecb30db662f9b94335676788/meson_options.txt#L96) and blackbox will pick it up. And it appears to be enabled in the current expression:
https://github.com/NixOS/nixpkgs/blob/1b8f21cb6152b964662fd5c79b54b3b52eb00368/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix#L80

as linsui pointed at, `blackbox-terminal.override { sixelSupport = true; }` should give sixel support.

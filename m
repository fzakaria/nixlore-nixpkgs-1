From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darling: fails to operate correctly if installed using nix-shell
Date: Sun, 02 Jun 2024 07:52:08 +0000
Message-ID: <316584.c2143738683@nixpkgs.nixlore.dev>
In-Reply-To: <316584@nixpkgs.nixlore.dev>
References: <316584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316584#issuecomment-2143738683
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a bug. Per nix's design setuid bits are not set in the store, that's why we have a module with a setuid wrapper instead: https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/programs/darling.nix#L14

Or you can run it as root with all the associated implications.

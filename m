From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nixpkgs/read-only:_fix_cross=E2=80=90comp?= =?utf-8?q?ilation?=
Date: Fri, 13 Jun 2025 18:47:33 +0000
Message-ID: <416276.c2971313788@nixpkgs.nixlore.dev>
In-Reply-To: <416276@nixpkgs.nixlore.dev>
References: <416276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416276#issuecomment-2971313788
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/349316, https://github.com/NixOS/nixpkgs/pull/362496, https://github.com/NixOS/nixpkgs/pull/362499 for some previous attempts at fixing this in the right place. I agree it would be an improvement but it seems like there’s multiple approaches we could take and there have been issues with it in the past. The standard Nixpkgs module already does this explicitly:

https://github.com/NixOS/nixpkgs/blob/9d92be2672ad50aa2856bd2a76343afa8239bc79/nixos/modules/misc/nixpkgs.nix#L351-L360

So I hope it is fine to fix this here for now to achieve parity, and if we later achieve something nicer, then both instances become redundant and we can drop them.

FWIW `programs.fish = { enable = true; useBabelfish = true; }` is an easy way to observe the problem here. Anything in NixOS that does `nativeBuildInputs = [ pkgs.foo ];` fails, including the default `environment.stub-ld.enable` and `services.udev.enable`. So I would say it is quite broken. `canExecute`, binfmt, and the Hydra cache can all obscure such problems.

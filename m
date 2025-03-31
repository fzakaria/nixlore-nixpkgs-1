From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goocanvas: unbreak GCC 14, modernize
Date: Mon, 31 Mar 2025 00:45:34 +0000
Message-ID: <394462.c2764850576@nixpkgs.nixlore.dev>
In-Reply-To: <394462@nixpkgs.nixlore.dev>
References: <394462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394462#issuecomment-2764850576
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your changes to `pkgs/development/libraries/goocanvas/default.nix` seem to be correct.

I'm asking you to try adding `env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion -Wno-error=implicit-function-declaration"` to the `perl-packages.nix` file within `GooCanvas`.
I've run `nix-build -A perl540Packages.GooCanvas` with all 4 different systems, and it seems to work.

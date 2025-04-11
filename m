From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Fri, 11 Apr 2025 05:29:50 +0000
Message-ID: <396518.c2795871546@nixpkgs.nixlore.dev>
In-Reply-To: <396518@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#issuecomment-2795871546
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i figured the NIX_LDFLAGS suggestion would have fixed darwin, but seems not that way. `nix-build -A pkgsCross.x86_64-darwin.mslicer` was erroring much earlier when i tried to reproduce: `error: Package ‘x86_64-apple-darwin-cctools-1010.6’ in /mnt/persist/plaintext/home/colin/dev/3rd/nixpkgs/pkgs/by-name/cc/cctools/package.nix:160 is not available on the requested hostPlatform`.

i've set `platforms = linux` instead: that should get CI to be happy at least.

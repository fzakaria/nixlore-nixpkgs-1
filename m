From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: gcc12 always first in PATH when `nix-shell -p gcc11` or `nix-shell -p gcc13`
Date: Tue, 23 Jan 2024 16:09:52 +0000
Message-ID: <283248.c1906397670@nixpkgs.nixlore.dev>
In-Reply-To: <283248@nixpkgs.nixlore.dev>
References: <283248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283248#issuecomment-1906397670
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, `nix-shell -p` always pulls in a gcc:

https://github.com/NixOS/nix/blob/master/src/nix-build/nix-build.cc#L276

> `joined << "{...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) \"shell\" { buildInputs = [ ";`

Nevertheless, something must have changed in the last couple of weeks.

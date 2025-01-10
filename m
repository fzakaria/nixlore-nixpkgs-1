From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 01:54:14 +0000
Message-ID: <331011.r2541396805@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#pullrequestreview-2541396805
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking at wrapBintoolsWith and wrapCCWith's source code, it seems that ld should go in bintools instead of cc, and clang/clang++ must not be prefixed with targetPrefix to be wrapped correctly:
https://github.com/NixOS/nixpkgs/blob/33bbc2e957dbe575605d0d09daebe2fbfcd2b3b1/pkgs/build-support/bintools-wrapper/default.nix#L233
https://github.com/NixOS/nixpkgs/blob/33bbc2e957dbe575605d0d09daebe2fbfcd2b3b1/pkgs/build-support/cc-wrapper/default.nix#L393
https://github.com/NixOS/nixpkgs/blob/33bbc2e957dbe575605d0d09daebe2fbfcd2b3b1/pkgs/build-support/cc-wrapper/default.nix#L407

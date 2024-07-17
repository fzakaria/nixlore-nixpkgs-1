From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wrapCC, wrapBintools: use absolute paths
Date: Wed, 17 Jul 2024 03:10:21 +0000
Message-ID: <314920.c2232283240@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920#issuecomment-2232283240
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do prefix target when target ≠ host, but the PATH lookup is still ambiguous in many cases. For example, I recently had to add a [workaround](https://github.com/NixOS/nixpkgs/blob/f299a8e9664cf246bccf5abec16ee4a6ab435c21/pkgs/development/web/nodejs/nodejs.nix#L138C3-L144) for this issue because a package required `libtool` from `darwin.cctools` and the latter shadowed `$AR = ar` from stdenv. Another example is https://github.com/NixOS/nixpkgs/pull/314920#issuecomment-2138797149.

Aside from occasional reference leaks, I think that using absolute paths is better than prefixing toolchain (i.e. __using Nix store paths instead of target prefixes__). That is because nativeBuildInputs and other flags from mkDerivation arguments take precedence over defaults and we also embed some platform-specific options in the wrapper itself.

Fixing unwanted references is easy in most cases and is a common task for Nixpkgs contributors, but I start questioning my sanity every time the build uses wrong toolchain because of PATH lookup.

FWIW, some packages already set these variables to absolute paths for non-trivial builds, e.g.
- gcc: https://github.com/NixOS/nixpkgs/blob/aa28fa2be9cc65c0c4fc3b7e3f6ba55e37d5f5c4/pkgs/development/libraries/gcc/libgcc/default.nix#L59-L75
- fast-downward: https://github.com/NixOS/nixpkgs/blob/aa28fa2be9cc65c0c4fc3b7e3f6ba55e37d5f5c4/pkgs/applications/science/logic/fast-downward/default.nix#L31-L33

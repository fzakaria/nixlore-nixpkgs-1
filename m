From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Fri, 29 Mar 2024 13:22:30 +0000
Message-ID: <299969.c2027240678@nixpkgs.nixlore.dev>
In-Reply-To: <299969@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#issuecomment-2027240678
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when are the files hashed?

The files are hashed after `postFetch`, check `pkgs/build-support/fetchzip/default.nix` for more details.

> where I can't tell where unpackCmd is defined.

Tarballs are handled in `_defaultUnpack`, a default element of `unpackCmdHooks` (in which `runOneHook unpackCmd` runs one hook), in `pkgs/stdenv/generic/setup.sh`, the same file you've mentioned.

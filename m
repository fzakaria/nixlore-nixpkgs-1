From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: fix cross
Date: Thu, 15 May 2025 06:17:02 +0000
Message-ID: <407238.c2882686789@nixpkgs.nixlore.dev>
In-Reply-To: <407238@nixpkgs.nixlore.dev>
References: <407238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407238#issuecomment-2882686789
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a few things, but they won't fix this issue yet.

https://github.com/micropython/micropython/blob/master/ports/unix/Makefile#L34

`uname -s` needs to be replaced, see `pkgs/by-name/ke/kew/package.nix` for an example.

https://github.com/micropython/micropython/blob/master/ports/unix/Makefile#L154

pkg-config needs to be prefixed as `${stdenv.cc.targetPrefix}pkg-config` (multiple instances in that file)

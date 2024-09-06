From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix cross-compiling to armv7
Date: Fri, 06 Sep 2024 00:14:16 +0000
Message-ID: <339822.c2332935310@nixpkgs.nixlore.dev>
In-Reply-To: <339822@nixpkgs.nixlore.dev>
References: <339822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339822#issuecomment-2332935310
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find any documentation on the `cmakeStaticLibFlags` attribute, and the only place it gets referenced ever is within this derivation (check with `grep -R "cmakeStaticLibFlags" $(nix eval nixpkgs#path)`). This derivation seems to only use that attribute if `multibitdepthSupport == true`, as defined by the preConfigure.

From what it looks like, it looks like the flags added in both the previous commit and this one are straight up being ignored. This is of course from my own limited understanding of the cmake build pipeline in a stdenv derivation, so take it with a grain of salt.

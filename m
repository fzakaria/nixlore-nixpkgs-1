From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Wed, 25 Sep 2024 04:18:24 +0000
Message-ID: <343185.c2372883342@nixpkgs.nixlore.dev>
In-Reply-To: <343185@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#issuecomment-2372883342
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build xmake with dependencies already available on Nixpkgs. And frankly speaking it's really ugly and unnecessary, Because the author of xmake uses such a hacky build system.

For example, [tboox/tbox](https://github.com/tboox/tbox) is a C library, and it has [specified configure options for xmake](https://github.com/xmake-io/xmake/blob/583f8e6944130e157ec85b8a975a76733b3eb775/core/src/tbox/xmake.sh#L23-L32). Hard-coding these options like you did in [tbox/default.nix](https://github.com/NixOS/nixpkgs/blob/9357f4f23713673f310988025d9dc261c20e70c6/pkgs/development/libraries/tbox/default.nix#L17-L22) is not generic, and you cannot expect the upstream keeps the same options all the time.

Not to say, adding a package like `xmake-core-sv` in the top-level is totally unnecessary.

The goal of Nixpkgs is not making software packing so idiosyncratic and complex. It will tremendously hurt user experience when they find the software is either unavailable, or behave weirdly compared to the same one provided by another package manager.

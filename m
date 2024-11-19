From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: fix darwin build
Date: Tue, 19 Nov 2024 01:42:37 +0000
Message-ID: <356983.c2484530398@nixpkgs.nixlore.dev>
In-Reply-To: <356983@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983#issuecomment-2484530398
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream non‐portable brokenness that causes problems with other platforms like musl too: https://github.com/libarchive/libarchive/issues/1819 https://github.com/libarchive/libarchive/issues/1766. AFAICT it’s wrong on glibc too, it just happens to work by accident somehow(?). It seems it was a regression introduced for MSYS2 support or something. I don’t think any major `libiconv` (Apple’s, glibc’s, …) ships a `.pc` file, so we probably shouldn’t ship one ourselves.

We should fix it by fixing the `.pc` file in `libarchive` as Homebrew does, invariant of platform: https://github.com/Homebrew/homebrew-core/blob/f8e9e8d4f30979dc99146b5877fce76be6d35124/Formula/lib/libarchive.rb.

The `-framework` stuff I’m not sure about, but it’s almost certainly something broken in Nix’s build system or in the `.pc` files of libraries it’s linking to.

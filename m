From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Wed, 23 Apr 2025 10:44:59 +0000
Message-ID: <400028.c2823871855@nixpkgs.nixlore.dev>
In-Reply-To: <400028@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#issuecomment-2823871855
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is [needed] on Linux, I guess (if you mean the `curl` crate). The program, however, still compiles successfully without curl and successfully downloads and install the nightly toolchain (curl backend is disabled by default).

However(2), among relatively big distros and OSes, only OpenSUSE (Tumbleweed, I haven't looked at the latest Leap)[^1] and FreeBSD[^2] use OpenSSL without Curl.

[^1]: https://build.opensuse.org/projects/devel:languages:rust/packages/rustup/files/rustup.spec?expand=1
[^2]: https://cgit.freebsd.org/ports/tree/devel/rustup-init/Makefile#n14

If dropping Curl isn't desired yet, I can drop that commit, and the Rust team will consider that whenever they're ready.

Also @LordGrimmauld, what do you think about your tool detecting Curl as unused in Rustup? I checked with `nix derivation show`, `nix-tree`, `curl`ed narInfo from the official cache, and it's still linked to Curl.

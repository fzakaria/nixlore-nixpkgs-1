From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use DWARF exception handling for i686-w64-mingw32
Date: Mon, 20 Oct 2025 11:46:34 +0000
Message-ID: <367564.c3421734936@nixpkgs.nixlore.dev>
In-Reply-To: <367564@nixpkgs.nixlore.dev>
References: <367564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367564#issuecomment-3421734936
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314
@emilazy

I ran into this issue independently, while writing some documentation on testing Rust code built for Windows in Wine.

I can confirm, this fix is needed to be able to build at all for `i686-pc-windows-gnu`; and after some digging, what I'm seeing here is sound.

The use case/motivation here is to run cross compiled packages against local Wine.
The `local` part is important- as it should be the current development build- not latest release.

By testing my projects against Wine, I am able to occasionally report issues such as [#56357](https://bugs.winehq.org/show_bug.cgi?id=56357) and [#56362](https://bugs.winehq.org/show_bug.cgi?id=56362). However, being unable to build for `i686-pc-windows-gnu` is a bit of a blocker given my switch from Arch to NixOS.

In any case, it is still somewhat possible by linking against `msvc` with [cargo-xwin](https://github.com/rust-cross/cargo-xwin); but it introduces unnecessary complexity.
e.g. If I put it as part of docs, now the user has to install Visual C++ redist into their WINEPREFIX, etc. It's undesireable here.

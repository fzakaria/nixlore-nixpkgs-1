From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce stub-ld build time closure
Date: Tue, 14 Jan 2025 16:49:23 +0000
Message-ID: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat pointed out in https://github.com/NixOS/nixpkgs/pull/269551 that due to stub-ld's build-time dependency on pkgsStatic for both 64bit and 32bit, there is a large build-time closure for NixOS tests which is painful for bisecting NixOS tests in staging.

stub-ld is a very simple c-program whose entire purpose it is to print a user-friendly error message when the global dynamic is attempted to be invoked.

I see a few options:

1. Don't use a stdenv. The program is so simple that we could conceivably just invoke the compile and link commands manually.
2. Use nolibc instead of musl as @Mic92 recommended. We only need it to do a print. 
3. Build it against the regular stdenv. I'm not quite sure why it's pkgsStatic actually. (cc @tejing1)

Regardless of these closure minimisations, we should look into disabling stub-ld for every NixOS test but the one which tests stub-ld itself. This really doesn't need to be tested in those as this is only ever invoked with binaries that assume a FHS which you should never find inside a NixOS test and even if you do, this is just a nicer error message.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373776

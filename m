From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.48.0 -> 3.49.0
Date: Wed, 12 Feb 2025 19:08:30 +0000
Message-ID: <381496.c2654616046@nixpkgs.nixlore.dev>
In-Reply-To: <381496@nixpkgs.nixlore.dev>
References: <381496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381496#issuecomment-2654616046
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is the effect of:
> Replace [Autotools](https://en.wikipedia.org/wiki/GNU_Autotools) with [Autosetup](https://msteveb.github.io/autosetup/) for the configure script used in the [precompiled amalgamation tarball](https://sqlite.org/amalgamation.html#amalgtarball). The configure script for the [canonical source code](https://sqlite.org/amalg-v-canon.html#canon) was changed to Autosetup in the previous (3.48.0) release. Only the main SQLite configure script in the amalgamation tarball is changed. The (deprecated) configuration script use by [TEA](https://www.tcl-lang.org/doc/tea/TEAOverview.html) subdirectory of the amalgamation tarball still relies on Autotools.

We'll need to remove a bunch of options that `nixpkgs` injects. In https://github.com/NixOS/nixpkgs/pull/380400 I removed vestigal `--oldincludedir`. More ubiquitous ones will need to be handled differently (most likely we would need to use `setOutputFlags = false;` and pass the subset that `sqlite` requires).

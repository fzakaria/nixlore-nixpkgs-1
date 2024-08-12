From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use pkgconf as our pkg-config implementation
Date: Mon, 12 Aug 2024 18:03:52 +0000
Message-ID: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original [freedesktop pkg-config implementation](https://freedesktop.org/wiki/Software/pkg-config/) we use is pretty dead (no stable release since 2017, no commits in 3 years, no code changes since 2019), and has a variety of issues, including an awkward circular GLib dependency that makes bootstrapping more annoying, and missing support for useful `.pc` features.

pkgconf is a compatible from‐scratch reimplementation that avoids all these issues; they have a (biased, naturally, but still) [comparison to pkg-config](http://pkgconf.org/features.html). Fedora has already [moved to pkgconf](https://fedoraproject.org/wiki/Changes/pkgconf_as_system_pkg-config_implementation) as its pkg-config implementation, as have Arch, Alpine, and [Debian](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1020799).

@reckenrode will be using pkgconf in the Darwin SDK rework because of build issues with pkg-config’s vendored GLib, so the problems here are not just theoretical. I think we should strongly consider moving wholesale to pkgconf.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334195

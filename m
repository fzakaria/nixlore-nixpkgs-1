From: "ljrk0" <ljrk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Package Valgrind suppression files in non-dev package
Date: Sat, 28 Sep 2024 22:53:47 +0000
Message-ID: <345182.c2381016461@nixpkgs.nixlore.dev>
In-Reply-To: <345182@nixpkgs.nixlore.dev>
References: <345182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345182#issuecomment-2381016461
X-GitHub-Login: ljrk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for coming back to me so quickly!

Ah, I didn't realize that `devbindir` was a nix-ism from [pkgs/development/libraries/glib/split-dev-programs.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glib/split-dev-programs.patch#L22)!  Of course the alternative would be to patch the `glib_valgrind_suppressions` variable introduced in [GNOME/glib/#3361](https://gitlab.gnome.org/GNOME/glib/-/merge_requests/3361) to point to `"$dev"` instead, however there are two things (in my opinion) against this:

1. That's quite a recent change and many projects are using `$prefix` to deduce the path. This (using `$prefix`/`datadir`) is even mentioned in the PR as "the way to usually do this", the variable is described as simply a more obvious way to expose the path. Indeed, that's how [libfprint does it](https://gitlab.freedesktop.org/libfprint/libfprint/-/blob/master/tests/meson.build#L352), which is how I stumbled upon this problem :-)

2. I'd argue it's the more sensible place to put things as valgrind is not used in the build process of a binary but afterwards. Moreover, it's not used while debugging anything related to glib, but debugging anything that (even transitively) depends on glib, in order to have better valgrind diagnostics/less false positives. As such, I'd personally expect it to exist everywhere where glib is installed.

That being said, I don't feel strongly about this -- one could also patch the path, but that'd need more adjustment from other projects and would need me to install `glib.dev` even if I don't touch any code ^^'

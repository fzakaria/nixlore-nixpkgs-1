From: "jimeh" <jimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 04 Apr 2025 08:08:10 +0000
Message-ID: <395169.c2777885077@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2777885077
X-GitHub-Login: jimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a little more digging into the build-time env var tidying I did which fixed Emacs' configure script's checking of libgccjit, the issue was duplicate entires in the `LIBRARY_PATH` env var.

With duplicate entries in `LIBRARY_PATH`, outputs built with libgccjit contain the same entries, duplicates and all as rpaths. And as we now know, macOS 15.4 refuses to load shared libraries with duplicate rpaths.

So, in theory, to get Emacs building in Nix, there are two things that needs to be done:

1. Duplicate rpaths needs to removed from `libgccjit.0.dylib` in the libgccjit package.
2. The `LIBRARY_PATH` environment variable must not have any duplicate entires during build time.

On the first topic, I previously posted the below snippet for the very exact build of libgccjit from nixpkgs 24.11 I have locally:

```
sudo install_name_tool -delete_rpath \
  '@loader_path' \
  /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
sudo install_name_tool -delete_rpath \
  '/nix/store/laq2hijsy5102qxmhw2z42rafprbisgd-libSystem-B/lib' \
  /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
```

For any other builds, you would first need to check the list of rpaths with `otool -l`, as the `-delete_rpath` command deletes the first matching rpath, so if there's two it'll remove one of the duplicates, but if there's only one, it'll remove it fully and probably break things.

For my [build script](https://github.com/jimeh/build-emacs-for-macos) at least, I plan to make it find and inspect the relevant `libgccjit.0.dylib` shared library, and programmatically find and remove all duplicate rpaths. This ensures things are both future-proof and idempotent.

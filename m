From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.formats.toml has large closure
Date: Thu, 06 Mar 2025 18:13:34 +0000
Message-ID: <387673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387673
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the title is using the write verbiage, but basically `pkgs.formats.toml` depends on a lot of things via `remarshal`: python3-rich -> python3-markdown-it -> python3-pytest-regressions ->  python3-matplotlib -> ffmpeg -> v4l.

I'm trying to build a rust package using a toml rewrite to wrap a systemd binary via an overlay and it's leading to infinite regression (if my analysis is correct, but that's a big if).

I'm not sure there's a perfect solution here, but maybe there's an alternative that could be used with a smaller dependency tree?  I'm still very much a beginner wrt packaging, but I feel like I remember seeing a python-minimal package or something.

Absolutely no idea if any of these would help, but maybe alternatively:

- Maybe there's another language that could be used for format conversion that has a smaller dependency tree.  I'm familiar with rust which has toml and yaml packages with similar datatypes, although the yaml package is (now) unmaintained.
- Could this be moved into `lib`? I'm not sure if that would avoid the `pkgs` issues
- Or `builtins`, I think there might have been previous discussions wrt this since `fromTOML` is in builtins

cc @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387673

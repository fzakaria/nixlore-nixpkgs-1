From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite: 3.48 will break some assumptions in the package definition
Date: Sat, 08 Feb 2025 16:40:32 +0000
Message-ID: <352802.c2645834978@nixpkgs.nixlore.dev>
In-Reply-To: <352802@nixpkgs.nixlore.dev>
References: <352802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352802#issuecomment-2645834978
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly question about `3.49.0`: when I attempt to update to 3.49.0 it fails now with `nixpkgs`'s generic builder as: https://github.com/NixOS/nixpkgs/pull/373944#issuecomment-2645813426

```
       > Error: Unknown option --oldincludedir
       > Try: 'configure --help' for options
```

`nixpkgs` passes `--oldincludedir=` unconditionally to `./configure` for a long while: https://github.com/NixOS/nixpkgs/commit/def75f028240ce2d38ec8e0707cc886c8b7596a4#diff-d5ce1dbe37e35a5baa932aac914a2f1a32ac46267f9400f2fff393f31d4aa44bR36

Looking at https://www.gnu.org/prep/standards/html_node/Directory-Variables.html it feels like it's something that predates `gcc` and it should be an alias to `--includedir=`. Looks like `cmake` also supports `CMAKE_INSTALL_OLDINCLUDEDIR`. Would `sqlite` add support for this flag as well?

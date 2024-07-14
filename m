From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quodlibet: clean up, alternative fix for Python 3.12
Date: Sun, 14 Jul 2024 10:20:17 +0000
Message-ID: <326924.c2227293337@nixpkgs.nixlore.dev>
In-Reply-To: <326924@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924#issuecomment-2227293337
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326924` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- quodlibet
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- quodlibet.dist
- quodlibet.doc

Same error every time:
```
=========================== short test summary info ============================
FAILED tests/plugin/test_covers.py::TCovers::test_cover_path_lastfm - KeyError: 'lastfm-cover'
= 1 failed, 3338 passed, 66 skipped, 5 deselected, 147 warnings in 96.79s (0:01:36) =
Error in sys.excepthook:

Original exception was:
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)
```
Why is it trying to access my current system? Also, the path does exist.

From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra attach fails with "NameError: name 'xsync' is not defined"
Date: Tue, 08 Oct 2024 15:02:08 +0000
Message-ID: <347294.c2400102223@nixpkgs.nixlore.dev>
In-Reply-To: <347294@nixpkgs.nixlore.dev>
References: <347294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347294#issuecomment-2400102223
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect finished.
```
2004f7c00f346eca5917c3f1cacaeca347fa2498 is the first bad commit
commit 2004f7c00f346eca5917c3f1cacaeca347fa2498 (HEAD)
Author: Daniel Höxtermann <daniel@hxtm.dev>
Date:   Sun Aug 4 16:58:05 2024 +0200

    xpra: 5.0.9 -> 6.1.2

 pkgs/tools/X11/xpra/default.nix      | 11 ++++-------
 pkgs/tools/X11/xpra/fix-122159.patch | 22 ++++++++++++----------
 pkgs/tools/X11/xpra/fix-41106.patch  | 14 +++++++-------
 pkgs/tools/X11/xpra/fix-paths.patch  | 37 -------------------------------------
 4 files changed, 23 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/tools/X11/xpra/fix-paths.patch
```
So it looks like 2004f7c00f346eca5917c3f1cacaeca347fa2498 is implicated, merged in #332295.

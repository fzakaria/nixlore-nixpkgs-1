From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: add patch for aiorpcx 0.24 compatibility
Date: Mon, 10 Feb 2025 15:54:48 +0000
Message-ID: <380708.c2648478313@nixpkgs.nixlore.dev>
In-Reply-To: <380708@nixpkgs.nixlore.dev>
References: <380708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380708#issuecomment-2648478313
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest you just drop the `fetchpatch` and use substituteInPlace to update `./contrib/requirements/requirements.txt` and `electrum/electrum`. While you are at it, I suggest to replace `--replace` with `--replace` in every call of `substituteInPlace`

I guess you ment `--replace-fail` and adapted the branch. It now also removes two useless `--replace` by reverting an old commit, and uses `substituteInPlace` instead of the patch file.  The changed `electrum.desktop` still works (shows up in Xfce start menu and starts electrum).

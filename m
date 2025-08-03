From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.nodejs
Date: Sun, 03 Aug 2025 11:22:54 +0000
Message-ID: <387658.c3148355562@nixpkgs.nixlore.dev>
In-Reply-To: <387658@nixpkgs.nixlore.dev>
References: <387658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387658#issuecomment-3148355562
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reproducing this bug using the tip of the `master` branch, and the build neither succeeded nor failed. Instead, the build got stuck at a certain point and never finished. I guess that you can’t try to reproduce this bug at the moment because there’s another bug that’s getting in the way.

I’m currently working on bisecting that other bug, and I’ve encountered a few commits where I was able to build `pkgsi686Linux.nodejs-slim_22` successfully (the build doesn’t get stuck and the build doesn’t fail):

- 28f39cbe4eeae9006c4dd870e85a8356390d91d5
- 2e32e6872519f05991261988d11b6ba0f6db33a4
- fd7f2c1f9cc540961d1c614928643ab8d57ee0e0
- 5267c2a9f98a2a661d66522c40afb17cb55f41c2

It’s possible that this build failure bug has already been fixed in the `master` branch, but we can’t tell whether or not it’s been fixed because of the other bug that makes the build gets stuck.

EDIT: I finished bisecting the bug where the build gets stuck. The first commit where the build gets stuck is d7211731d89af9d8930fab948a1a372e15119a02.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Sun, 02 Jun 2024 22:15:51 +0000
Message-ID: <315949.c2144038669@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2144038669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs/build-support/` is a good fit for these files.  There are over 400 other "build-support" files like these in that directory.

Almost 500 files inside less than 200 directories? It looks like a mess if you ask me.
This is why I do not believe the old hierarchy is a good fit for anything at all.

Further,
- We can easily throw everything at `misc` and conceptually nothing will change into the old hierarchy.
- The fetchers can - and certainly will - be migrate to by-name. This will remove most of the raison d'ètre of build-support directory
- many of the files inside are independent packages themselves. They can be migrated to by-name, defeating even more the purposes of this directory.

Further
- `pkgs/build-support/` was a serious hurdle when I tried to migrate gettext to by-name, because gettext expression tries to access a file outside gettext directory - namely, a setup hook that consisted on Bash files.

Further
- way before RFC 140 be a thing, emacs-modes floated around pkgs and it was migrated to elisp-packages. The benefits of this migration were rather small initially, nonetheless it certainly improved Emacs Nix ecosystem maintenance along the Nixpkgs life line, even more after that dreadful debasement of Emacs to staging.
  - About this, remember that [a mere 22-line modification that affects only Emacs Lisp packages](https://github.com/NixOS/nixpkgs/pull/316726) causes mass rebuilds.

> whether Emacs can be migrated to "by-name" is unclear to me, which makes the potential benefit of this PR rather small.

The organization provided by this provides a way bigger benefit, I would say,  given what I wrote above.

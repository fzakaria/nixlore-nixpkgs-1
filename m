From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Fri, 31 May 2024 15:43:28 +0000
Message-ID: <315949.c2142528236@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2142528236
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What else prevent Emacs from migrating to by-name if this PR is merged?
> 

The most obvious is the use of `darwin.apple_sdk.callPackage` instead of pure `callPackage`. 
This is very hard, given [that whole banzé about splicing](https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383282367) and other dark corners of Nixpkgs.

The second, and conceptually most complicated to deal with, is the use of `recurseIntoAttrs`, or, more accurately, the fact we tailored a custom wrapper over mkDerivation to use as a single function that builds all four Emacs versions (namely, 28, 29 and their Macport counterparts) and a convenient bunch of flavors (gtk, pgtk, nox...).

This is a similar situation to some other package sets like the multiple versions of `nv-codec-headers`.

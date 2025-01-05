From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.matgeom: 1.2.3 -> 1.2.4
Date: Sun, 05 Jan 2025 22:37:10 +0000
Message-ID: <297791.c2571773968@nixpkgs.nixlore.dev>
In-Reply-To: <297791@nixpkgs.nixlore.dev>
References: <297791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297791#issuecomment-2571773968
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, after some investigation, matgeom 1.2.4 has a slightly broken release tarball. The tarball's Octave manifest (`PKG_ADD` and `PKG_DEL`) mention `polynomialsCurves2d`, but that particular module was removed before this release. The scripts to build the Octave tarball were not fully updated to account for this, so Octave believes they should exist, even though they were removed. Any output about `polynomialCurves2d` missing during build is expected.

There are newer releases of matgeom, but Octave is not their primary target, so they do not release for Octave as frequently. We would have to do quite a bit of hacking to support these newer versions of matgeom, because we would have to build it for Octave before compiling it with Octave.

This auto-update seems fine other than the `polynomialCurves2d` messages, so I am inclined to merge this. I don't use matgeom, so I cannot say whether or not it is broken, since it does not have any tests.

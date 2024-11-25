From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 18:46:47 +0000
Message-ID: <357053.r2459306702@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#pullrequestreview-2459306702
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the files which already load the attrs file before sourcing stdenv are straight-forward.

A lot of files can easily be verified to be passed to `mkDerivation`'s `builder` argument. Those are the cases that are straight up broken with structuredAttrs and easily fixed by loading the attrs file globally.

There are some remaining cases which are more special and need more attention. I left comments on each of them. Maybe I need to split some of these into a separate clean-up commit.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Tue, 24 Oct 2023 07:21:51 +0000
Message-ID: <263082.c1776661357@nixpkgs.nixlore.dev>
In-Reply-To: <263082@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#issuecomment-1776661357
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is similar to NixOS/nixpkgs#204387

Well, I think they're sort of orthogonal (and both are a good idea).  It looks like `checkExecutableOnBuild`  always succeeds when the `__spliced` attribute is missing even if it should be there -- whereas the point of this PR is to emit a warning in exactly that situation.  Currently it takes way too long to figure out if a problem is caused by splicing not happening.

You should merge yours first since mine isn't done and is easier to rebase.

From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Thu, 25 Apr 2024 08:54:35 +0000
Message-ID: <279260.c2076694963@nixpkgs.nixlore.dev>
In-Reply-To: <279260@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#issuecomment-2076694963
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there are 5 packages that use `wrapAppImage` instead of `wrapType2`.
Documentation doesn't mention the existence of the former at all.
Also, while in `wrapType2` `extraPkgs` defaults to `[ ]`, the same doesn't apply to `wrapAppImage` (which has no default).
It _seems_ to me that  `wrapAppImage` is only meant to be called by `wrapType2` and nothing else.

Should I convert all the usages of `wrapAppImage` to `wrapType2`?
Or just put `extraPkgs ? pkgs: [ ]` in `wrapAppImage`?

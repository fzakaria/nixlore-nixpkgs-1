From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 03:14:43 +0000
Message-ID: <269356.c1833040947@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1833040947
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will add a comment with the above semantics.

I have done this (commit 836c6692447f4dc0ad5ff79da92c280494c6ee20) <- will edit when I push it

> is, why this would be necessary on package sets which don't have `recurseIntoAttrs`? Why would it recurse into them at all in the first place?

`recurseIntoAttrs` is magical, and affects `nix-env` in ways that are not expressed in Nix code.  `nix-env` contains an attrset-walking routine written in C++ which checks for `recurseIntoAttrs`.  Its semantics are poorly-defined.

The new `release-attrpaths-superset.nix` contains an attrset-walker which is written entirely in Nix.  It does not use the C++ attrset walker, and therefore totally ignores `recurseIntoAttrs`.

> Also if your hope is that Nixpkgs one day fully evaluates without errors,

I do.  In fact, that day is today.  Go ahead, check out this PR and run the command at the top of `release-attrpaths-superset.nix`.

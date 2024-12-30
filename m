From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 15:56:34 +0000
Message-ID: <369421.c2565654823@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2565654823
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a bit of a code smell to have [`freebsd.ports`] in nixpkgs, since it's hard to make it play nice with the rest of the tree...

Entirely fair, and I won't stand in the way of removing it.  I'm just going for the lowest-touch change that won't break things when setting `recurseIntoAttrs` by default... mostly because I have no idea about the BSD-specific parts of nixpkgs, even though I'd been meaning to get into it.  :sweat_smile: 
Speaking of, thanks a bunch for your work there, and in nixpkgs in general.  I think it's great for our software distribution which is useable on a wider variety of opensource OSes.

Going back to the issue at hand, in principle we could tar the `{free, net, open}bsd` attrsets with the `dontRecurseIntoAttrs` brush, but I'd prefer not: that would effectively hide the `os-specific/bsd` tree from nixpkgs' QA tooling, when this change exposed issues like `libspl`'s broken metadata.

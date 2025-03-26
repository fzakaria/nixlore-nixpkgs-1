From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Wed, 26 Mar 2025 12:57:24 +0000
Message-ID: <393381.c2754314769@nixpkgs.nixlore.dev>
In-Reply-To: <393381@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#issuecomment-2754314769
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not excited about this solution, but it gets the job done.

It’s fine as a temporary workaround, but I think we should submit a patch that removes `st_size` from directory stat comparison (since it’s filesystem-dependent). Note that directory entries are always diffed before stat metadata.
See
- https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/5585fd12ead39ca8321564af140b3bb32eb9b068/diffoscope/comparators/directory.py#L85
- https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/5585fd12ead39ca8321564af140b3bb32eb9b068/diffoscope/comparators/directory.py#L263-L274

Note: I don’t have Debian Salsa account and registration confirmation can take up to a few days (see https://wiki.debian.org/Salsa/Doc#Users).

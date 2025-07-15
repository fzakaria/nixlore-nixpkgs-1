From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker: drop
Date: Tue, 15 Jul 2025 04:32:17 +0000
Message-ID: <424038.c3071856633@nixpkgs.nixlore.dev>
In-Reply-To: <424038@nixpkgs.nixlore.dev>
References: <424038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424038#issuecomment-3071856633
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any ideas? If no novel ideas are found, should we (a) hash four FODs, (b) check in huge lock file, (c) leave it and migrate the moment #414837 is merged, or (d) drop the package?

I would prefer the options in the following order:
1. C: Best maintainability currently, it works even if it doesn't follow best practices.
2. A: While less optimal, this would still acceptably maintainable .
3. B: Gigantic lock files in nixpkgs already are a scourge since they just grow the total repo size. It may need to be done if it has to but don't expect me to support it.
4. D: I don't see a reason why we should drop a perfectly functional package (even if the packaging is suboptimal). Upstream is still well maintained.

Migration to https://github.com/NixOS/nixpkgs/pull/414837 the moment it is merged is probably a given from me.

I had previously looked into the yarn solution but i didn't really have the motivation to keep running against that wall. It certainly is promising but something tells me that either the original lockfiles are too old, the yarn generation has an issue, or we are missing something of substantial significance.

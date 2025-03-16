From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Sun, 16 Mar 2025 15:47:33 +0000
Message-ID: <385402.c2727509653@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2727509653
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Woah cool speedup - shouldn't we replace zlib everywhere?

Switching libraries changed the hashes in the `fetchgit` tests that kept the `.git` directory, so the zlib-ng outputs aren't byte-for-byte identical to the zlib ones. I expect that's fine in the vast majority of cases &ndash; changing the dependencies would change the derivation output anyway &ndash; but I wouldn't want to assume those changes don't cause more significant issues for at least some packages, so it's probably safer to approach this on a package-by-package basis.

That said, a project to switch over on a package-by-package basis seems like it could produce a decent performance increase across Nixpkgs as a whole!

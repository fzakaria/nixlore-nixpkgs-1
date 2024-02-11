From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Sun, 11 Feb 2024 22:31:20 +0000
Message-ID: <284568.c1937895746@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#issuecomment-1937895746
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented `excludedPackages` and flags for `go list` commands and started fixing the many test failures. An early feedback on the general design of the changes to the builder would be much appreciated. Putting this PR from draft to ready-for-review so people know they can start reviewing, even there are still fixes for many packages missing (currently at 'd' in alphabetical order).

One point I thought about is whether we should move most of the functions we define in the builder into the configure flag. Currently, the `checkPhase` depends on `buildPhase`, so `checkPhase` will always fail when `buildPhase` if overridden. Maybe even into an external file, coding this amount of bash inline isn't that fun.

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sat, 28 Dec 2024 22:47:39 +0000
Message-ID: <359984.c2564526928@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#issuecomment-2564526928
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The CI failure seems unrelated (invalid metadata for `libspl`, I've yet to track down the root cause)~~

It's actually related: making `lib.packagesFromDirectoryRecursive` set `recurseForDerivations` caused some derivations to be found by the test infrastructure, when they previously weren't.

I guess this is a good sign that `packagesFromDirectoryRecursive` needs to set `recurseForDerivations`, as users won't do it on their own... and arguably *couldn't* in the general case, prior to this PR, short of walking the produced tree on their own  :sweat_smile: 

PS: Marking as off-topic, since it's related to a change which got pushed back into a follow-up PR.

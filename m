From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:27:16 +0000
Message-ID: <413892.c2993555836@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993555836
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. You want it to work for test files too, and for that we need https://github.com/NixOS/nixpkgs/pull/403839.
So we'd have the following relations:

module file <-> test (this PR)
test <-> test files (#403839)

Alternatively, you could sidestep the module system and make everything directory-based with CODEOWNERS.
That would be neatly organized and have no performance concerns whatsoever.
It just doesn't extend beyond the repo, whereas a module based solution *might*.

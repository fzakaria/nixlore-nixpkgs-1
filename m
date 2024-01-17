From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Wed, 17 Jan 2024 20:45:55 +0000
Message-ID: <281576.c1896660979@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-1896660979
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alrighty, had a chance to take a look @yannham!

First, the segfaults you were seeing: the root of the problem is that bash doesn't have higher-order functions, so when you wrote stuff like postFixupHooks+=(autoFixElfFiles addCudaCompatRunpath) it was adding autoFixElfFiles and addCudaCompatRunpath as separate fixup hooks. As a result, the autoFixElfFiles wasn't receiving any arguments -- when you tried to run $1 "$f" you were getting segfaults because $1 wasn't set.

To work around the lack of higher-order functions and the fact that bash will eagerly evaluate things, I made wrapper functions for each of the two setup hooks this refactors -- they basically thunks because they just postpone the evaluation of the the thing we care about.

To make debugging these easier in the future, I added some conditionals to catch improper usage of the setup hooks.

Additionally, I changed indentation to be consistent.

I've updated and force-pushed your commit with these changes; feel free to take what you want from them.

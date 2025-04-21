From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 21 Apr 2025 13:14:05 +0000
Message-ID: <394444.c2818386806@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2818386806
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the feedback! Is it a normal practice to have a separate package for a major version upgrade, like cmake4 instead of cmake? If yes, what are the best examples to check and does it make sense to change this PR to a separate cmake4 package?

This only makes sense if there are major incompatibilities and API breaks. A typical example is libsoup_2_4 -> libsoup_3 (which i recently worked on): it has a different pkg-config specification and is generally not a drop-in replacement.

Assuming nothing major breaks, doing a drop-in upgrade is preferred. *If* something major breaks, it might make sense to make `cmake` point to cmake 4.x, and add a `cmake3` that can be selected (crucially, opt-in!) for packages where cmake 4.x breaks. I'd *hope* cmake 4.x just works, because cmake itself does try to keep api compatibility accross versions.

From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 04:28:44 +0000
Message-ID: <275701.c2002303456@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-2002303456
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh, I just realized that this won't work in the case of an activated venv. Ok, @domenkozar is right, we need a good set of test cases. I'll work on that first.

Yeah, that is the fundamental problem—we cannot statically know at creation time of the wrapper what our `argv[0]` path should actually be.

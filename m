From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor icu and init 74.2
Date: Tue, 20 Feb 2024 20:53:40 +0000
Message-ID: <290266.c1955071369@nixpkgs.nixlore.dev>
In-Reply-To: <290266@nixpkgs.nixlore.dev>
References: <290266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290266#issuecomment-1955071369
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, speaking about checking for rebuilds: `nix-instantiate` producing the same derivation before and after means that there is no need to rebuild the derivation, or any of its dependants (also known as reverse-dependencies or rev-deps). Which is quite a bit cheaper to check than doing a rebuild.

Actual icu-originating rebuild would definitely go to staging, you are absolutely correct here. But expression refactoring should typically target zero rebuilds as a goal, and then have some kind of an answer why this goal is not achievable (if it is not achievable). Often any reasonable answer is good enough, though!

(Adding a not-yet-used version of ICU very similar to the previous ones counts separately, and it has low impact )

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: migrate to pytest-cov-stub
Date: Sun, 04 Aug 2024 20:36:33 +0000
Message-ID: <331138.c2267661418@nixpkgs.nixlore.dev>
In-Reply-To: <331138@nixpkgs.nixlore.dev>
References: <331138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331138#issuecomment-2267661418
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plan to migrate bit by bit in separate PRs both to minimize merge conflicts and to catch errors early.

This pr primarily greps for `--cov`, and there are a plethora of these cases left.
I assume once i do a `s/pytest-cov/pytest-cov-stub/g` I'll run into checks that fail due to a different version than what they're expecting, if they pin `pytest-cov` as an optional dependency. I think the fix then will be `pythonRelaxDeps` rather than changing the version of pytest-cov-stub

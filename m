From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reformat Nixpkgs
Date: Tue, 07 Jan 2025 21:46:28 +0000
Message-ID: <322520.c2576284686@nixpkgs.nixlore.dev>
In-Reply-To: <322520@nixpkgs.nixlore.dev>
References: <322520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322520#issuecomment-2576284686
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only relevant for pushes regarding a change in the definition of the formatter used for CI, right?

No it's for any random PR that introduces a new Nix file. The problem is that nothing forces CI to rerun before the PR can be merged, even if the formatter version has changed on master. So to the merger it looks like CI is green, but if you ran it again it would fail. This would be fixed by merge queues, but [that needs some work](https://github.com/NixOS/org/issues/39). This is only a problem with PRs introducing _new_ files, because all existing files will have to be reformatted to pass CI already in the PR that updates the formatter version.

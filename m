From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: switch back to isolated config with env vars turned on
Date: Fri, 10 Nov 2023 18:35:52 +0000
Message-ID: <266498.c1806235391@nixpkgs.nixlore.dev>
In-Reply-To: <266498@nixpkgs.nixlore.dev>
References: <266498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266498#issuecomment-1806235391
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually I prefer a passsthru smoke-test, like in Spigot package.

I was under the impression `installCheckPhase` was preferred for simple does-it-execute tests like this (independent of stuff like `testVersion` which gets annoying when upstream doesn't update the version number in their source), but it seems that guidance was rejected in #119731 (despite reviewers having since urged me to do otherwise to get PRs merged...)

I'll change it to a `runCommand` in `passthru.tests` to match the current guidance in the Nixpkgs manual, thanks @AndersonTorres!

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: switch back to isolated config with env vars turned on
Date: Fri, 10 Nov 2023 17:49:27 +0000
Message-ID: <266498.c1806165103@nixpkgs.nixlore.dev>
In-Reply-To: <266498@nixpkgs.nixlore.dev>
References: <266498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266498#issuecomment-1806165103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a actual technical reason or is this a personal opinion of yours? 

This is not a test suite from FreeCAD maintainers (like, say [Zig does with its test directory](https://github.com/ziglang/zig/tree/master/test)). It is just a smoke test we are doing for our own benefit.

So, it looks reasonable to me to treat it as a `passthru.tests`.
It is a test from Nixpkgs team to Nixpkgs team, so it is reasonable to separate it from the rest of building logic.

Indeed, a very similar test is so typical it was encoded as a `passthru.tests`; namely, `testers.testVersion`.

Also, separating such tests from the main building logic avoids recompilation when the test suite needs to be updated. It is a bit frustrating to recompile the otherwise same code just because `-v` is now `--version`.

These are the _technical reasons_. However I will not impose them in any sense. Treat it as a suggestion.

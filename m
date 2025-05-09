From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.11.8 -> 0.11.9, exclude ty crate tests
Date: Fri, 09 May 2025 21:32:24 +0000
Message-ID: <405660.c2867915725@nixpkgs.nixlore.dev>
In-Reply-To: <405660@nixpkgs.nixlore.dev>
References: <405660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405660#issuecomment-2867915725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage nice catch; indeed this is being tested with the sandbox off; I suppose the sandbox prevents file system notifications from reaching `ty`. Indeed, I had spotted a similar message in the passthru.tests of the [ty PR](https://github.com/NixOS/nixpkgs/pull/405281/checks?check_run_id=41943509905).
> For this PR, it should suffice to selectively build the `ruff*` crates as proposed; I'll have a look at the ty PR separately; I imagine simply skipping [these tests](https://github.com/astral-sh/ruff/blob/7a48477c6797ae817c33994e5cddb7f8375118bb/crates/ty/tests/file_watching.rs) is the right decision.

Sure, disable the tests that require escaping the sandbox.



> On a side-note, I suppose this sort of business makes it reasonable for me to add myself to the `ruff` package's `meta.maintainers` list; would that be alright with you?

Definitely, go for it :)
(in a dedicated commit though)

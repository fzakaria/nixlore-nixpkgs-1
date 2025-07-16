From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmc-cli: fix tests with Darwin sandbox
Date: Wed, 16 Jul 2025 21:16:04 +0000
Message-ID: <424389.c3080863382@nixpkgs.nixlore.dev>
In-Reply-To: <424389@nixpkgs.nixlore.dev>
References: <424389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424389#issuecomment-3080863382
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests being skipped on this PR look to be the same tests that required making the home directory of the tests writable in my original implementation.

I tried running this on all 4 platforms without `writableTmpDirAsHomeHook` (but while skipping those tests on Darwin only). For x86_64-linux and aarch64-linux, `list_exercises_with_client_test` and `list_courses_with_client_test` fail, but `all_integration_tests` still passes. Darwin passes (because the relevant tests are disabled).

> It makes me wonder if the `writableTmpDirAsHomeHook` has some functionality issues when it comes to darwin sandbox, or if this is just a coincidence. Could be worth investigating doing this by setting the home directory in the configure phase with a raw environment variable, see if it produces different results. Of course, since this has been merged already, I suppose it is lower priority.

[pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh) is very simple, so I suspect not.

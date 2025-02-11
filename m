From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.3.22 -> 0.4.7
Date: Tue, 11 Feb 2025 16:15:41 +0000
Message-ID: <360911.c2651304182@nixpkgs.nixlore.dev>
In-Reply-To: <360911@nixpkgs.nixlore.dev>
References: <360911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360911#issuecomment-2651304182
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the tests that require network access can be disabled, so the remaining tests can be run: https://github.com/NixOS/nixpkgs/pull/368568/files#diff-7c03a2bf3c01ca165a76a40fe13b7f06de321f90fbb4725bfe52d5a6f07a52feR40

The referenced code runs the python test suite on the python bindings. So I don't think they are applicable here.

Currently this PR runs "cargo test" for the oxigraph-cli. This exercises the functionality exposed by the cli, like "load and dump", queries, http api, etc... (see oxigraph/cli/src/main.rs).
I believe this is enough for packaging it.

(There is also a "testsuite" directory, but that looks more like conformance testing for developers.
And most libraries the cli depends have their own tests. Since we are not seperatly packaging them, I did not bother to figure out how to run their tests)

> This has a merge conflict which needs to be resolved.

Resolved, rebased on master, and bumped version.

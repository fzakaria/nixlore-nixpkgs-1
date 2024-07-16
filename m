From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 16 Jul 2024 11:03:24 +0000
Message-ID: <325844.c2230618061@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2230618061
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don’t really have confidence in running this test suite at all right now if https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2218300065 is true. […] The comments in https://github.com/NixOS/nixpkgs/pull/313982 suggest that the tests might have been causing issues on Linux, too.

Hm, maybe `enableParallelChecking = false` could help? Looks like we run multiple test suits in parallel and for some reason one of them rebuilds node binary (and running `test-ci-js` just exposed this behavior).

I think the underlying `tools/test.py` script that runs some of these tests can also be used with an external node binary (via `--shell` flag), so perhaps we can move integration tests to `passthru` in a separate derivation.

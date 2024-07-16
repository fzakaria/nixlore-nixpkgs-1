From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 16 Jul 2024 10:24:26 +0000
Message-ID: <325844.c2230548230@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2230548230
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t really have confidence in running this test suite at all right now if https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2218300065 is true. I’d rather figure out what’s causing that race condition than play whack‐a‐mole with its consequences. It wasn’t a case of individual tests failing, but the tests suddenly breaking nondeterministically at random points. Unfortunately I don’t have the Node.js build system expertise to really dig in to the cause. The comments in https://github.com/NixOS/nixpkgs/pull/313982 suggest that the tests might have been causing issues on Linux, too.

If the race condition is truly `x86_64-darwin`‐only then I’m fine with disabling these tests only on that platform, though.

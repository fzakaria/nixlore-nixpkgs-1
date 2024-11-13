From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: don't use vendored libs in tests
Date: Wed, 13 Nov 2024 14:35:58 +0000
Message-ID: <355345.c2473800383@nixpkgs.nixlore.dev>
In-Reply-To: <355345@nixpkgs.nixlore.dev>
References: <355345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355345#issuecomment-2473800383
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aha. So the primary service the Travis CI CMake file is providing to us is to swallow all the errors?

it's weird -- like when it couldn't compile stuff due to the vendored zlib it didn't report the compile error, ran the tests, and then failed -- which is what this PR aimed to fix ( and does).

but, yeah, it seems like the test failures aren't getting reported. feel like I should've just left the tests disabled. they already were disabled for aarch64 and only were running on x64 darwin and linux.

even with 10% failing that's like 140 tests that would need to be disabled. maybe there is a regex that matches...

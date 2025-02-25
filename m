From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 20:33:32 +0000
Message-ID: <380683.c2683222579@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2683222579
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The function may not be the best place for that, but something in the test needs to see whether it's on a platform that supports symlink permissions in the first place - otherwise the Linux version of the test will "fail to fail properly" because `noBrokenSymlinks` won't have anything to report there (symlinks are always readable).

See my comment on `stdenv.hostPlatform.isLinux`, which you can use to conditionally add the test for unreadable symlinks.

> Trying to make sure I'm understanding correctly: Should I remove the `pass-*-allowed` test for unreadable symlinks (and the corresponding part of the combined broken-symlinks test) because it can't actually succeed, or should it be changed to expect an error, just a different error than the normal fail version? Or is there some other option that I'm missing?

The `pass-*-allowed` tests should succeed because the tests should only verify behavior of the hook: in the case where the hook is disabled and broken symlinks exist, we should expect success (because the hook does not run and so the build does not fail).

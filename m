From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 22:45:04 +0000
Message-ID: <380683.c2683461711@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2683461711
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See my comment on `stdenv.hostPlatform.isLinux`, which you can use to conditionally add the test for unreadable symlinks.

Got it. So far it sounds like Darwin and the *BSDs are the ones where I need to worry about symlink permissions, so I'll set it up to run on those for now.

> The `pass-*-allowed` tests should succeed because the tests should only verify behavior of the hook: in the case where the hook is disabled and broken symlinks exist, we should expect success (because the hook does not run and so the build does not fail).

Well, that's the thing: the `pass-*-allowed` tests _should_ succeed, but they aren't. The test only disables the `noBrokenSymlinks` hook, not any of the others - so those other hooks end up getting `readlink` errors.

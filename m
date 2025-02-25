From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 18:03:44 +0000
Message-ID: <380683.c2682877526@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2682877526
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've _almost_ got it. The problem now is the `pass-*-allowed` versions of the test, on macOS/Darwin. The `dontCheckForBrokenSymlinks` argument successfully skips the `noBrokenSymlinks` hook… which allows the other hooks to find the unreadable symlink and die during `readlink`, causing the test to fail. This applies to the `unreadable-symlink` test and the combined `broken-symlinks` test, in both the `absolute` and `relative` variants. Any suggestions?

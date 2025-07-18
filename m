From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Fri, 18 Jul 2025 13:21:54 +0000
Message-ID: <323382.c3089471275@nixpkgs.nixlore.dev>
In-Reply-To: <323382@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#issuecomment-3089471275
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that this PR forgot to remove the old `kcc` package, the one in `pkgs/applications/graphics/kcc/default.nix`.

I'll open a PR that removes it.

Also, for whatever reason, wrapQtAppsHook doesn't try to wrap executables that are not binaries.
See:
https://github.com/NixOS/nixpkgs/blob/f6e9250bf054dc068c5a1999f74e3cf73ba68946/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh#L84-L85

So by taking out the explicit wrapping logic, `wrapQtAppsHook` no longer does anything (because the python scripts are just text)

(Maybe this is why the wayland problem was showing up)

And also because of this `p7zip` no longer gets added to the PATH.

I'll open a version bump PR in which I'll try to fix these things.

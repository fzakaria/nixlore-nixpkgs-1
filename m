From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: remove android cruft
Date: Tue, 13 May 2025 18:51:15 +0000
Message-ID: <406682.c2877611349@nixpkgs.nixlore.dev>
In-Reply-To: <406682@nixpkgs.nixlore.dev>
References: <406682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406682#issuecomment-2877611349
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On related notes for @NixOS/android:

- It looks like the autoupdate for Android packages is not looking at the correct attribute, despite it working from the update.nix maintainer script.
- We should probably take full ownership of androidndkPkgs by moving it inside androidenv. There are hardcoded NDK versions in there, and we just tried to get rid of all those.
- Secondarily, this currently basically only works for building simple packages like GNU Hello because xcrypt and ncurses (and others) appear broken under cross to Android. This is unsurprising, but still worth a mention.

I'll probably start working on these, but help is already appreciated. :-)

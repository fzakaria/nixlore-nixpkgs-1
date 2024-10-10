From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Thu, 10 Oct 2024 17:12:06 +0000
Message-ID: <347724.c2405645572@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2405645572
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD" makes my PC shut itself down

you might want to add `--build-args "--cores <n> --max-jobs  <m>"` where n*m is less than your number of cpu core minus a margin of your choosing to the nixpkgs-review command.

That being said, usually when one forgets that, the worst that can happen is that the memory and the swap are completely full, which will freeze your PC for some minutes before the linux oom killer decides to kill some stuff, but it should not shut down. If your pc shuts down, that is a bit worrisome. You should monitor temperature... Anyway, that's outside the scope of this PR.

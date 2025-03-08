From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {earbuds,espanso,evebox,elmPackages.elm-test-rs}: use fetchCargoVendor
Date: Sat, 08 Mar 2025 18:37:55 +0000
Message-ID: <388183.c2708437432@nixpkgs.nixlore.dev>
In-Reply-To: <388183@nixpkgs.nixlore.dev>
References: <388183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388183#issuecomment-2708437432
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a known issue (NIX_SSL_CERT_FILE is unreadable even though it is supposed to be). Sandbox relaxing is the current easiest workaround, as you have discovered.

Btw can you try running `nix-build -A ffmpeg.src --check`? (It has a fetchgit-based source).
In theory that also shouldn't work because of the aforementioned unreadable file.
I just want to double check that it happens for others too.

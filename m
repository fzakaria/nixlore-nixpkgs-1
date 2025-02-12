From: "iteratee" <iteratee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Wed, 12 Feb 2025 18:35:56 +0000
Message-ID: <347965.c2654546386@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2654546386
X-GitHub-Login: iteratee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into an issue with this change and ghc locale detection. I'm on ubuntu with glibc 2.39, and with this PR, ghc (and cowsay) fail to correctly identify the `C.UTF-8` locale.

Before this PR, cowsay would fail on `en_US.UTF-8`, but succeed with `C.UTF-8`. After this PR, it fails for both. I tried adding the glibcLocales and glibcLocalesUtf8 packages to the environment, but ghc still can't correctly identify `C.UTF-8`.

I'm happy to try and track things down further if you could use help.

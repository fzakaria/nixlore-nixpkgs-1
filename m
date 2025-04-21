From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-{input,video}-*: remove darwin exclusions
Date: Mon, 21 Apr 2025 20:12:42 +0000
Message-ID: <399650.c2819406952@nixpkgs.nixlore.dev>
In-Reply-To: <399650@nixpkgs.nixlore.dev>
References: <399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399650#issuecomment-2819406952
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perlPackages.OpenGL` is a mess. There’s a new upstream version that has some macOS fixes, but it still wants to run an OpenGL test at build time to figure out the supported OpenGL version and extensions, which is all kinds of nonsense. We currently hard‐code a file from Mesa/Linux that I assume won’t work properly for macOS. Doesn’t seem worth fixing to me, as it seems like the only in‐tree user is `PDL`, which itself has no users. No obligation to mark it as `broken` immediately, though it saves Hydra a little work to, and I’ll probably end up doing it myself anyway because I ran into it in another PR, or just dropping it.

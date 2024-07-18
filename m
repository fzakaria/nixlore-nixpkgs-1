From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: fix darwin build
Date: Thu, 18 Jul 2024 19:09:02 +0000
Message-ID: <322724.c2237344903@nixpkgs.nixlore.dev>
In-Reply-To: <322724@nixpkgs.nixlore.dev>
References: <322724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322724#issuecomment-2237344903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `ffmpeg_7-full` on native `x86_64-darwin`.

It seems dodgy that `quirc` contains a `.so` on a platform that uses `.dylib`. I don’t know if that’s the cause or not, but it looks like @toonn, who I know was working on this recently, got that fixed upstream: https://github.com/dlbeer/quirc/pull/144.

Perhaps we could consider including that patch or bumping to that commit and see if it fixes the issue?

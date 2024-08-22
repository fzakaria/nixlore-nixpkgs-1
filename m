From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{ffmpeg-light,opencv{,-extra}}: remove overrides
Date: Thu, 22 Aug 2024 14:03:07 +0000
Message-ID: <336110.c2304756078@nixpkgs.nixlore.dev>
In-Reply-To: <336110@nixpkgs.nixlore.dev>
References: <336110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336110#issuecomment-2304756078
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.opencv{2,3}` are gone for good already. `pkgs.ffmpeg_4` still exists for now, but we’re trying to get rid of it entirely; see https://github.com/NixOS/nixpkgs/pull/336401 (we’re mostly just blocked on Spotify, REAPER, and ROCm).

Both Haskell packages are currently broken in Nixpkgs anyway; `opencv-extra` because of `opencv`. Both `opencv` and `ffmpeg-light` have open pull requests migrating them to newer versions of OpenCV and FFmpeg. Those PRs have positive upstream feedback and also fix the build with newer GHCs, so I presume that if these packages ever begin to work again, they would need different dependency overrides, anyway. That would require patching `cabal2nix` in the case of `opencv`.

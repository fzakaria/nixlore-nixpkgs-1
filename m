From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Enable darwin builds for some packages depending on mesa
Date: Fri, 18 Oct 2024 01:45:00 +0000
Message-ID: <349186.c2421062992@nixpkgs.nixlore.dev>
In-Reply-To: <349186@nixpkgs.nixlore.dev>
References: <349186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349186#issuecomment-2421062992
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages with just `libGL` should be good, assuming they build. The cases where both `libGL` and `libX11` are used are highly suspicious. For all of those, it is most likely that either they should not bring in `libX11` on Darwin, or that they should bring in `libGLX` instead of `libGL`. Unfortunately I don’t know enough about the Haskell package set to say how this could reasonably be achieved.

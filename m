From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: prevent Xcode version sniffing
Date: Tue, 01 Jul 2025 07:39:45 +0000
Message-ID: <421405.c3022329119@nixpkgs.nixlore.dev>
In-Reply-To: <421405@nixpkgs.nixlore.dev>
References: <421405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421405#issuecomment-3022329119
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem happened on `staging-next-25.05`: https://hydra.nixos.org/build/300813628
> 
> I don't see the issue on master: https://hydra.nixos.org/job/nixpkgs/trunk/kdePackages.qttranslations.aarch64-darwin

True, but this PR generally prevents build failure of Qt modules if xcodebuild is not in PATH. The simpler alternative would be adding `xcbuild` just to the `nativeBuildInputs` of `qttranslations` (for all other Qt modules, xcbuild is currently propagated by qtbase).

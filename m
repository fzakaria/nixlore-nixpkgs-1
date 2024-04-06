From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6: kcm modules broken outside plasma desktop
Date: Sat, 06 Apr 2024 15:51:33 +0000
Message-ID: <296999.c2041123459@nixpkgs.nixlore.dev>
In-Reply-To: <296999@nixpkgs.nixlore.dev>
References: <296999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296999#issuecomment-2041123459
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it should be plasma-pa that has the dependencies. The KCM (KDE Configuration Modules) are supposed to be modular, so each module should include its own dependencies. If we suppose that `plasma-pa` is the only KCM module whose config GUI needs `kirigami-addons` (It almost certainly isn't in reality), then in theory it should be possible for a system without `plasma-pa` to install and use `systemsettings` without pulling in `kirigami-addons`.

I experimented with adding `kirigami-addons` and `kitemmodels` to `pkgs/kde/plasma/plasma-pa/default.nix`, but neither adding them to `extraBuildInputs` nor `extraPropagatedBuildInputs` made any difference.

On a 'conventional' linux system, all these dependencies would install their bits in the same location e.g. `/usr/share/qt6/plugins` or something, which would be included in an environment variable such as QT_PLUGIN_PATH, so . On NixOS, I believe it adds each individual `/nix/store/<package>/share/whatever` to the environment variable, but I haven't yet had a chance to study how NixOS constructs qt6 / plasma 6 plugins paths.

Random thoughts:
* This whole "find the qt plugins in the path at runtime" thing is completely unnecessary on nixos, since we instantiate an entire system instead of just shoehorning new packages into an existing system
* NixOS is bad at optional dependencies (i.e. the idea that package X can be installed without package Y, but if both X and Y are installed, X will automatically gain optional functionality from Y)

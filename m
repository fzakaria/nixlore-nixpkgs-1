From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32, python3Packages.wxpython: update to libsoup_3
Date: Mon, 14 Apr 2025 19:55:48 +0000
Message-ID: <398405.c2802842948@nixpkgs.nixlore.dev>
In-Reply-To: <398405@nixpkgs.nixlore.dev>
References: <398405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398405#issuecomment-2802842948
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken packages on master:
- beamPackages.erlang-ls: checkPhase fail (directory permissions) on master
- beamPackages.*: dependency fail, erlang-ls
- digikam: broke with Qt 6.9
- dvdstyler: fails test compile in configure phase
- easyabc: dependency fail (cx-freeze)
- fityk: missing boost lib
- kicad: flaky with many build cores, unrelated
- odamex: dependency fail, missing `alsa-lib`
- perlPackages.Wx: Cryptic failure that is present on master already
- perlPackages.*: dependency fails on perlPackages.WX
- scorched3d: fails to link against OpenAL
- sonic-pi: ruby gem version mismatch for dependencies
- sooperlooper: Gcc14 (`-fpermissive`)
- slic3r: dependency fail, the perl stuff listed above

Fixes included:
- prusa-slicer
- prusa-slicer.debug

I conclude: this currently does not break any existing package that wasn't broken before.

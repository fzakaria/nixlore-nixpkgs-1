From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Wed, 14 May 2025 19:49:40 +0000
Message-ID: <406611.c2881380038@nixpkgs.nixlore.dev>
In-Reply-To: <406611@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#issuecomment-2881380038
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works:
- rules in `heimdall-udev-rules` by adding them to `services.udev.packages`
- `heimdall` on linux
- `heimdall-frontend` on linux - but it needs heimdall on PATH so it has to be used in eg. `nix shell nixpkgs#heimdall-gui` instead of `nix run nixpkgs#heimdall-gui`
- `heimdall.exe` on windows using `nix build nixpkgs#pkgsCross.mingwW64.heimdall`

if anyone can test if this builds and runs on macos it would be cool.

also I'm thinking if we need the GUI at all since apparently it's not even compatbile with regular samsung firmware and uses some custom format - no idea if anyone ever packaged a fw compatible with it.

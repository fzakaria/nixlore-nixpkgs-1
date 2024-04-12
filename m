From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Fri, 12 Apr 2024 21:00:28 +0000
Message-ID: <274129.c2052524832@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-2052524832
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anyway, 23.11 is over soon so maybe it will work with 24.05 and version 71 (instead of version 68 in 23.11)

Ah, that confirms my other hunch. 

The patch was made against version 70 (now at 71, but should still work), which means the stable nixos branch doesnt have the required changes, as usually there aren't backports for extension updates/fixes. 

You should be able to pull the extension packages from `nixos-unstable` while keeping your overall system on `23.11` if that floats your boat. Flake inputs are best for this, instead of using overlays.

Or you can also just wait till a new release is made, though then you'll again be behind on extensions updates till the next release.

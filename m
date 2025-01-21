From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_13.rtl8821ce
Date: Tue, 21 Jan 2025 05:35:53 +0000
Message-ID: <375432.c2603698205@nixpkgs.nixlore.dev>
In-Reply-To: <375432@nixpkgs.nixlore.dev>
References: <375432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375432#issuecomment-2603698205
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file:
```
file: Failed to open '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/kernel.release': No such file or directory
```
Exists here:
```
cat /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build/include/config/kernel.release
6.13.0
```
Not sure what's making it look in the wrong place. You can also go to /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source and run `make -d modules` there which fails with the exact same error. This is also true for 6.12.9 (/nix/store/vrchq86cyw1v0vknns6alh4gkbh6wb0n-linux-6.12.9-dev/lib/modules/6.12.9/source) but the package still builds for some reason so the problem might be something entirely different.

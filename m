From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: FileChooser dialog causes crash when saving
Date: Wed, 06 Dec 2023 09:34:40 +0000
Message-ID: <271991.c1842514196@nixpkgs.nixlore.dev>
In-Reply-To: <271991@nixpkgs.nixlore.dev>
References: <271991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271991#issuecomment-1842514196
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[scannerdump_gtk3.log](https://github.com/NixOS/nixpkgs/files/13579033/scannerdump_gtk3.log)
Just to cross-check I did nothing stupid here, I translated command to:
```
NIX_DEBUG_INFO_DIRS=$(nix-build -E '(builtins.getFlake "/home/me/flakeloc").homeConfigurations."me@machine".pkgs.gtk3.debug')/lib/debug:$(nix-build -E '(builtins.getFlake "/home/me/flakeloc").homeConfigurations."me@machine".pkgs.glib.debug')/lib/debug
```
Better taking nixpkgs master ?

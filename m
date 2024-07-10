From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpactor
Date: Wed, 10 Jul 2024 09:36:37 +0000
Message-ID: <325776.c2220025012@nixpkgs.nixlore.dev>
In-Reply-To: <325776@nixpkgs.nixlore.dev>
References: <325776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325776#issuecomment-2220025012
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that when installing the bash completion it fails running the binary phpactor on the line `#!/usr/bin/env php` : it doesn't find php. Building the package on `nixos-24.05` triggers the same error but apparently it does not crash `installShellCompletion`. Indeed on nixos-unstable `installShellCompletion` now checks the output : https://github.com/NixOS/nixpkgs/blob/16e401f01842c5bb2499e78c1fe227f939c0c474/pkgs/build-support/setup-hooks/install-shell-files.sh#L223 So I guess the shell completion does not work on nixos-24.05 and now generate a build failure on nixos-unstable.

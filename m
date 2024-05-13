From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython
Date: Mon, 13 May 2024 15:49:22 +0000
Message-ID: <311390.c2108074236@nixpkgs.nixlore.dev>
In-Reply-To: <311390@nixpkgs.nixlore.dev>
References: <311390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311390#issuecomment-2108074236
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @stv0g,

this doesn't seem like an `dnspython` problem.
Building `nix-build -A python311Packages.dns` works without issues (on `aarch64-darwin` and `x86_64-darwin`)

This seems to be a problem specifically related to `pynitrokey`. 

Also note: `aarch64-darwin` is not supported by `pynitrokey` on nixOS (because `python311Packages.spsdk` depends on `python311Packages.libusbsio` depends on `libusbsio` which depends on `systemd`).
This would have shown directly as a warining when you try to build it:

`error: Package ‘systemd-minimal-252.5’ in /Volumes/extern/git/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:724 is not supported on ‘aarch64-darwin’, refusing to evaluate.`

Please ask @frogamic (maintainer) for support

From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.pyqt5
Date: Wed, 09 Apr 2025 12:42:40 +0000
Message-ID: <383885.c2789575863@nixpkgs.nixlore.dev>
In-Reply-To: <383885@nixpkgs.nixlore.dev>
References: <383885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383885#issuecomment-2789575863
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah: I think what's going on is that this package has multiple 'outputs': not just the default 'out' (`/nix/store/vkdd0if2rkbl2vx58phk8g39k7qavgjh-python3.12-pyqt5-5.15.10`), but also a separate `dist` (`/nix/store/hbbimhqxhklgz823mvy31325c3jqhfp8-python3.12-pyqt5-5.15.10-dist`). `--check` checks all outputs and stops at the first mismatch. With your change, it seems the default `out` output is now deterministic, but the `dist` output (which you can build independently with `nix-build . -A pythonPackages.pyqt5.dist`) still has differences (timestamps leaking into the wheel archive).

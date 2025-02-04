From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scipy: 1.14.1 -> 1.15.1
Date: Tue, 04 Feb 2025 14:38:19 +0000
Message-ID: <370923.c2634172591@nixpkgs.nixlore.dev>
In-Reply-To: <370923@nixpkgs.nixlore.dev>
References: <370923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370923#issuecomment-2634172591
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pythran is only used directly by `scipy` and `scikit-image` (leaf package), which I tested both to build on the community's `x86_64-linux` builder with the Pythran update.

I'm thinking of not waiting for upstream regarding that failure, because we already disable a few tests failing on aarch64-darwin here:

https://github.com/NixOS/nixpkgs/blob/7e259cee4d0119361acfe375e827f83edfcbd0c9/pkgs/development/python-modules/scipy/default.nix#L131-L140

OTH, with or without the `pythran` update, the community's Darwin aarch64 builder experiences more failing tests regarding the Nix-prefetched datasets:

https://gist.github.com/doronbehar/531ad7b9caaa435a0d9997da21debd45

Downloaded with these Nix statements:

https://github.com/NixOS/nixpkgs/blob/7e259cee4d0119361acfe375e827f83edfcbd0c9/pkgs/development/python-modules/scipy/default.nix#L144-L160

https://github.com/NixOS/nixpkgs/blob/7e259cee4d0119361acfe375e827f83edfcbd0c9/pkgs/development/python-modules/scipy/default.nix#L53-L64

Do you have an explanation to why do I experience these failures only locally?

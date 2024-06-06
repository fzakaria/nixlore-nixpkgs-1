From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: segmentation fault 0ad
Date: Thu, 06 Jun 2024 18:22:48 +0000
Message-ID: <312804.c2153138474@nixpkgs.nixlore.dev>
In-Reply-To: <312804@nixpkgs.nixlore.dev>
References: <312804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312804#issuecomment-2153138474
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0ad requires a wrapper to run correctly](https://github.com/NixOS/nixpkgs/blob/a73df7dc951cdc1dd7060340a524f0124cec4986/pkgs/games/0ad/wrapper.nix), as it needs the `ZEROAD_ROOTDIR` environment variable to be set. There really shouldn't be a reason for running unwrapped packages directly like that, and a crash is to be expected.

Simply use the wrapped `zeroad` package, and it should work just fine (at least, it worked fine on my machine)

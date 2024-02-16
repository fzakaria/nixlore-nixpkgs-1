From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.tikzplotlib
Date: Fri, 16 Feb 2024 19:50:53 +0000
Message-ID: <289305.c1949229523@nixpkgs.nixlore.dev>
In-Reply-To: <289305@nixpkgs.nixlore.dev>
References: <289305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289305#issuecomment-1949229523
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can confirm it is an upstream bug:
https://github.com/nschloe/tikzplotlib/issues/559
https://github.com/nschloe/tikzplotlib/issues/595

The "solution" is to use matplotlib 3.6, but I guess in nixpkgs a single version is used at a time. The last working upgrade is from 09116080bca0c6836c08b4718783185383b8a13d I guess (I tried using virtualenv + pip + nix-ld + `export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:$NIX_LD_LIBRARY_PATH"`)

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Fri, 27 Dec 2024 01:31:40 +0000
Message-ID: <368440.c2563219175@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2563219175
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable `withVmaf`:

https://github.com/NixOS/nixpkgs/blob/162b4bf7b304b9a655ee01da216924946293f760/pkgs/development/libraries/ffmpeg/generic.nix#L125

Or override the flags it's built with, via an overlay (since you want to modify all instances of the package in your closure):

https://github.com/NixOS/nixpkgs/blob/162b4bf7b304b9a655ee01da216924946293f760/pkgs/by-name/li/libvmaf/package.nix#L34

PS. expecting AVX support is somewhat reasonable (it's 10-15 years old) but expecting AVX-512 support (added in #108002) is really too extreme, even AMD processors from 4 years ago don't support it.

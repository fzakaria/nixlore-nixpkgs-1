From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libimobiledevice support for Windows
Date: Sat, 13 Jul 2024 04:13:49 +0000
Message-ID: <326700.c2226764566@nixpkgs.nixlore.dev>
In-Reply-To: <326700@nixpkgs.nixlore.dev>
References: <326700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326700#issuecomment-2226764566
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigating, this is due to a missing `iphlpapi.h` header + lib that is required. ~~Apparently its intended to be provided through mingw itself, but seems to be missing.~~ The main packages I see that contain it are zig and the wine packages.

~~EDIT: Might be possible this requires MSVC for compilation :/ so much for Nix-ing it up.~~

EDIT 2: I find it in an MSYS2 environment. So it definitely exists. It just seems they are missing from the pkgsCross.mingwW64 environment. Any ideas why, not very familiar in this territory as you can probably guess

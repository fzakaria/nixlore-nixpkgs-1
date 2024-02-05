From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cmake on mipsel
Date: Mon, 05 Feb 2024 10:01:51 +0000
Message-ID: <284734.c1926614090@nixpkgs.nixlore.dev>
In-Reply-To: <284734@nixpkgs.nixlore.dev>
References: <284734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284734#issuecomment-1926614090
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's surprising it seems to have worked fine until 3.26.4 ;)

It looks like cmake is built with cmake in this case, and does have some provisions for cross-compiling: AFAICS creating a [`CMAKE_TOOLCHAIN_FILE`](https://cmake.org/cmake/help/latest/variable/CMAKE_TOOLCHAIN_FILE.html) and setting [`CMAKE_SYSTEM_PROCESSOR`](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_PROCESSOR.html) in there should add the correct settings to link in `libatomic` here.

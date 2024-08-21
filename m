From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libftdi1 incorrect pkg-config file
Date: Wed, 21 Aug 2024 20:42:26 +0000
Message-ID: <336369.c2302978439@nixpkgs.nixlore.dev>
In-Reply-To: <336369@nixpkgs.nixlore.dev>
References: <336369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336369#issuecomment-2302978439
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be relevant to notify upstream? I believe the offending line is [here](http://developer.intra2net.com/git/?p=libftdi;a=blob;f=CMakeLists.txt;h=2ce1ad4b74855530e2027ef79f217943fde76df4;hb=master#l173): set(libdir      ${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}). Nix sets CMAKE_INSTALL_LIBDIR to an absolute path (allowed, according to the [cmake docs](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html), but not recommended), but libftdi assumes that it's relative.

Yes please. Replacing `${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}` with `${CMAKE_INSTALL_FULL_LIBDIR}` upstream should fix the issue.

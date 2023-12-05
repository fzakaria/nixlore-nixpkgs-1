From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.cmake
Date: Tue, 05 Dec 2023 10:32:26 +0000
Message-ID: <271428.c1840474352@nixpkgs.nixlore.dev>
In-Reply-To: <271428@nixpkgs.nixlore.dev>
References: <271428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271428#issuecomment-1840474352
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cmake cannot be built in static mode (needed to compile most programs statistically like `pkgsStatic.libiio`).

You don't need a static CMake to do a static build.  The CMake used should be the one for the build platform, i.e. `pkgsStatic.buildPackages.cmake`.  Generally you'll get this automatically when `cmake` is in `nativeBuildInputs`.

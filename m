From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sat, 03 Aug 2024 21:06:46 +0000
Message-ID: <331795.c2267149813@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2267149813
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emitting Xcode is not really useful for Nix, so I don’t see that as a very compelling argument as to how the hooks should work, especially if the hooks were split off from the build system generator packages themselves.

CMake supports Makefiles, Ninja, Visual Studio, Xcode, and whatever “Green Hills MULTI” is. Of those, Makefiles and Ninja are the only ones likely to ever be used in a Nix derivation using the CMake hook to drive the build, and wherever Ninja works it’s preferable. (There are a few CMake edge‐case antipatterns that can make Ninja builds not work properly, so of course there would have to be a fallback.)

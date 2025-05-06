From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.73 -> 4.0.8
Date: Tue, 06 May 2025 17:27:35 +0000
Message-ID: <380263.c2855381156@nixpkgs.nixlore.dev>
In-Reply-To: <380263@nixpkgs.nixlore.dev>
References: <380263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380263#issuecomment-2855381156
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got it -- running local builds to confirm before pushing to this branch.

It appears to be that `googletest` just needs to change to `gtest` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/binaryen/default.nix#L41. The only reason it fails on linux is because tests are only currently run on linux: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/binaryen/default.nix#L80.

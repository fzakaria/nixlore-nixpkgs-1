From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sat, 14 Sep 2024 09:46:52 +0000
Message-ID: <340215.c2350933639@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2350933639
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zydis`: https://github.com/shadps4-emu/shadPS4/pull/546

> the `zydis` commit in externals is from an unreleased dev branch (with an incompatible change) which will ultimately be v5, so v4 library need to be rejected

Our `zydis` package has no dependencies aside from `cmake`, so prolly fine to drop it from `buildInputs` and use the vendored one for now.

`vulkan-memory-allocator`: AFAICT the CMake config module doesn't expose its version, so it fails to determine if it satisfies the version constraint. Need to apply https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/commit/257138b8f5686ae84491a3df9f90a77d5660c3bd to our package.

`sdl3`: https://github.com/NixOS/nixpkgs/pull/326699

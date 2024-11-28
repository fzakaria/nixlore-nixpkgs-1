From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.vpl-gpu-rt
Date: Thu, 28 Nov 2024 21:16:52 +0000
Message-ID: <359086.c2506764193@nixpkgs.nixlore.dev>
In-Reply-To: <359086@nixpkgs.nixlore.dev>
References: <359086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359086#issuecomment-2506764193
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main library `libmfx-gen.so` seems to have a hard dependency on the x86_64-only assembly optimizations in `contrib/ipp`.
I think marking `vpl-gpu-rt` as broken on anything but `x86_64` would be appropriate.

If someone else wants to dig into the CMake files, here is the dependency chain leading to `ipp_sse4`:
`${mfxlibname}` -> `mfxcore` -> `${LIBS}` -> `${IPP_LIBS}` -> `ipp` -> `ipp_sse4`

The main CMakeFiles of interest here are `contrib/ipp/CMakeLists.txt` for the SSE4 optimized `ipp` library and `_studio/mfx_lib/CMakeLists.txt` for the `mfx-gen1` library.

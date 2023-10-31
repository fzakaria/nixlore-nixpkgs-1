From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 31 Oct 2023 22:28:17 +0000
Message-ID: <264621.c1788121758@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1788121758
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the cause of onevpl-intel-gpu being broken on aarch64-linux is this part of upstream's cmake:
```cmake
add_library(mfx_require_sse4_properties INTERFACE)

if (CMAKE_C_COMPILER_ID MATCHES Intel)
  target_compile_options(mfx_require_sse4_properties
    INTERFACE
      $<$<PLATFORM_ID:Windows>: /arch:sse4.2>
      $<$<PLATFORM_ID:Linux>:   -xsse4.2>
    )
else()
  target_compile_options(mfx_require_sse4_properties
    INTERFACE
      # on Windows MSVC SSE4.2 supported by default
      $<$<PLATFORM_ID:Linux>:   -msse4.2>
    )
endif()
```
which goes beyond my cmake ability to patch. I agree that aarch64-linux hosts should be able to use this intel gpu driver, but obviously intel has been narrow-minded in their implementation as of now :)

I marked this driver as broken for aarch64 for now

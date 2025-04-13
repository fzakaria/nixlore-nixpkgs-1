From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.arm-embedded.clangStdenv
Date: Sun, 13 Apr 2025 17:12:32 +0000
Message-ID: <395349.c2800037560@nixpkgs.nixlore.dev>
In-Reply-To: <395349@nixpkgs.nixlore.dev>
References: <395349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395349#issuecomment-2800037560
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the relevant part of [compiler-rt's CMake](https://github.com/llvm/llvm-project/blob/release/19.x/compiler-rt/lib/builtins/CMakeLists.txt#L632):
```cmake
set(arm_sync_SOURCES
  arm/sync_fetch_and_add_4.S
  # ...
)
# ...
if(MINGW)
  # ...
elseif(NOT WIN32)
  # TODO the EABI sources should only be added to EABI targets
  set(arm_SOURCES
    ${arm_or_thumb2_base_SOURCES}
    ${arm_sync_SOURCES}
    ${arm_EABI_SOURCES}
    ${arm_Thumb1_SOURCES}
  )
  # ...
endif()
# ...
set(armv4t_SOURCES ${arm_min_SOURCES})
set(armv5te_SOURCES ${arm_min_SOURCES})
set(armv6_SOURCES ${arm_min_SOURCES})
set(armhf_SOURCES ${arm_SOURCES})
set(armv7_SOURCES ${arm_SOURCES})
set(armv7s_SOURCES ${arm_SOURCES})
set(armv7k_SOURCES ${arm_SOURCES})
```

My guess is that, when the target is `arm-none-eabi`, `arm_SOURCES` gets selected instead of `armv4t_SOURCES`. And `arm_SOURCES` depends on `arm_sync_SOURCES`, which lists our failing source file. I don't know if the LLVM team expects this behavior or not.

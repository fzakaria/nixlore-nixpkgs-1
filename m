From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 2.13.1 -> 2.14.0
Date: Wed, 04 Jun 2025 17:49:18 +0000
Message-ID: <407710.r2897603013@nixpkgs.nixlore.dev>
In-Reply-To: <407710@nixpkgs.nixlore.dev>
References: <407710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407710#pullrequestreview-2897603013
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407710`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- animeko
- qmplay2 (qmplay2-qt6)

  :white_check_mark: 7 packages built:

- audacious
- audacious-plugins
- libsidplayfp
- libsidplayfp.doc
- qmmp
- qmplay2-qt5
- sidplayfp

---

`animeko`: Missing unrelated library:
  ```
  error: auto-patchelf could not satisfy dependency libtheoraenc.so.1 wanted by /nix/store/8l4jv7m3znyqr3gmqza3555fbp9zxici-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
  error: auto-patchelf could not satisfy dependency libtheoradec.so.1 wanted by /nix/store/8l4jv7m3znyqr3gmqza3555fbp9zxici-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
  ```
`qmplay2`: Unrelated (Vulkan-related?) failure:
```
FAILED: src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o 
/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++ -DNOMINMAX -DQMVK_WAIT_TIMEOUT_MS=2500 -DQT_USE_QSTRINGBUILDER -DQ_ENTER_EVENT=QEnterEvent -DUSE_OPENGL -DUSE_VULKAN -DUSE_YOUTUBEDL -DVK_NO_PROTOTYPES -DVULKAN_HPP_NO_STRUCT_SETTERS -DVULKAN_HPP_TYPESAFE_CONVERSION -D__STDC_CONSTANT_MACROS -D__STDC_LIMIT_MACROS -I/build/source/build/src/qmvk/QmVk_autogen/include -I/build/source/src/qmplay2/vulkan/headers/include -Wall -Wno-deprecated-declarations  -g0 -fvisibility=hidden -fvisibility-inlines-hidden -O3 -DNDEBUG -std=gnu++17 -fPIC -MD -MT src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o -MF src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o.d -o src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o -c /build/source/src/qmvk/AbstractInstance.cpp
In file included from /build/source/src/qmvk/AbstractInstance.cpp:7:
/build/source/src/qmvk/AbstractInstance.hpp:32:22: error: 'DispatchLoaderDynamic' in namespace 'vk' does not name a type
   32 |     static const vk::DispatchLoaderDynamic &getDispatchLoaderDynamic();
      |                      ^~~~~~~~~~~~~~~~~~~~~
[...]
```

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>

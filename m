From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: fix darwin build, use openvdb 12; openvdb_11: drop
Date: Sun, 04 May 2025 03:46:14 +0000
Message-ID: <403854.c2848985453@nixpkgs.nixlore.dev>
In-Reply-To: <403854@nixpkgs.nixlore.dev>
References: <403854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403854#issuecomment-2848985453
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall I'm able to reproduce the bug:

```
Failed to compile library:
source/kernel/device/metal/compat.h:414:30: error: 'thread_position_in_grid' attribute only applies to parameters and global builtin variables
```

Blender appears to choose Metal features based on the runtime macOS version:

```mm
// cycles/device/metal/device_impl.mm
if (@available(macos 14.0, *)) {
  /* Use Program Scope Global Built-ins, when available. */
  global_defines += "#define __METAL_GLOBAL_BUILTINS__\n";
}
```
```cpp
// cycles/kernel/device/metal/compat.h
#ifdef __METAL_GLOBAL_BUILTINS__
const uint metal_global_id [[thread_position_in_grid]];
```

I've successfully rendered a cube using GPU (Metal) with apple-sdk_15 on macOS 15.4.1. Just use the latest SDK and let Blender handle falling back on older systems.

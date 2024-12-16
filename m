From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] makes symlinks for wgpu-native library where odin expects
Date: Mon, 16 Dec 2024 09:02:26 +0000
Message-ID: <365445.r2505559529@nixpkgs.nixlore.dev>
In-Reply-To: <365445@nixpkgs.nixlore.dev>
References: <365445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365445#pullrequestreview-2505559529
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- The version override doesn't do anything. As the src hash (and `cargoHash` for dependencies) is not updated, it will always compile from the cached 22.1.0.5 source.
  **Please remove the version parameter again entirely.**
- We should not downgrade to an older _patch_ release to make Odin happy. Instead, Odin should be patched to accept 22.1.0.5.
  **Edit: most likely it is sufficient to update Odin, as wgpu-odin's release a month ago uses 22.1.0.5**
- Ideally, Odin should be patched to dynamically link to wgpu-native and the static library should again be removed from the output. To go the extra mile, you can check for `stdenv.hostPlatform.isStatic` and then output either the dynamic or the static library in wgpu-native, and apply the patch for dynamic linking in Odin (or not).
  **Edit: Odin wgpu already supports this by setting `WGPU_USE_SYSTEM_LIBRARIES`.**
- Adding the `WGPU_NATIVE_VERSION` env var is a good idea, thx! However, reading from upstream's CI, this should be `"v${version}"` instead.
- Please undo the unrelated formatting changes in `wgpu-native/package.nix`.

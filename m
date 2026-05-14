From: "StanAngeloff" <StanAngeloff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix vulkan support
Date: Thu, 14 May 2026 11:24:05 +0000
Message-ID: <378184.c4450231862@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184#issuecomment-4450231862
X-GitHub-Login: StanAngeloff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2¢ after [struggling](https://github.com/StanAngeloff/nix-meridian/commit/be1551d16544fd840a628796dc2cac0bc8888763#diff-757285af14a116cc6c6674730f856ec789535bb7e1bfa9573940337758a65011) to get Brave to enable Vulkan rendering and also hardware video decode.

ANGLE Vulkan didn't work without two additional fixes that `google-chrome/package.nix` already applies:

1. Replace the bundled `libvulkan.so.1` with [a symlink to `vulkan-loader`](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/go/google-chrome/package.nix#L236-L238)
2. `patchelf --set-rpath` on `libEGL.so`/`libGLESv2.so` so ANGLE [can find `libvulkan` and `libGL` at runtime](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/go/google-chrome/package.nix#L277-L278)

Without these, `DefaultANGLEVulkan`/`VulkanFromANGLE` fail silently with `VK_ERROR_INCOMPATIBLE_DRIVER` and ANGLE falls back to OpenGL.

Tested on Intel Iris Xe (RPL-U), Wayland/GNOME, Mesa 25.2.6, Brave 1.90.121.

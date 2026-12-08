From: "tuxnode" <tuxnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor vulkan errors on non-nixos distros
Date: Tue, 08 Dec 2026 08:56:25 +0000
Message-ID: <337761.c7511587370@nixpkgs.nixlore.dev>
In-Reply-To: <337761@nixpkgs.nixlore.dev>
References: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761#issuecomment-7511587370
X-GitHub-Login: tuxnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update with current nixpkgs (`27.05pre1135301.9166c1c574e3`) and `zed-editor` 1.31.0:

`nixVulkanIntel` built against the same nixpkgs revision works here:

- GPU: Intel UHD 750 (RKL GT1), i915
- Adapter: Intel open-source Mesa driver, Mesa 26.3.1, Vulkan backend
- Zed log: `Selected GPU adapter: "Intel(R) Graphics (RKL GT1)" (Vulkan)` and `Rendered first frame`
- Window appears normally (`WM_CLASS=dev.zed.Zed`)
- No `Failed to create surface` / `Found no drivers`

So the nixGL wrapper remains a working workaround.

The remaining packaging question is whether `zed-editor` should provide a non-NixOS fallback automatically. Naively adding Nix Mesa to the wrapper would override the user's driver choice on NixOS (e.g. NVIDIA), so it would need to be conditional or opt-in.

From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DXVK-NVAPI: Symbol not declated in scope
Date: Sun, 18 May 2025 19:09:41 +0000
Message-ID: <408466.c2889158491@nixpkgs.nixlore.dev>
In-Reply-To: <408466@nixpkgs.nixlore.dev>
References: <408466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408466#issuecomment-2889158491
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if you build vulkan-headers with `VK_ENABLE_BETA_EXTENSIONS` or try an older version (< 1.4.310) - https://github.com/KhronosGroup/Vulkan-Headers/commit/cacef3039d277c448c89336290ec3937270b0996#diff-e222ae95c2b0d5082b94d6086fb1c24da18ee31384c1a39840df3b9152023ee6R876-R879

Monado had the same issue, I think dxvk-nvapi needs to be updated to support vulkan-headers >= 1.4.310. This is a similar patch for monado: https://gitlab.freedesktop.org/monado/monado/-/commit/2a6932d46dad9aa957205e8a47ec2baa33041076.patch

Edit: this should probably be closed since dxvk-nvapi in not packaged in nixpkgs. You should build dxvk-nvapi with the version of vulkan-headers set for the submodule - 1.4.304.

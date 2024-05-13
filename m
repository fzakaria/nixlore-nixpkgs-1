From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 13 May 2024 00:37:04 +0000
Message-ID: <279789.c2106436817@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2106436817
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that errors like `amdgpu 0000:e7:00.0: [drm] *ERROR* [CONNECTOR:111:DP-5] Requesting EDID firmware "edid/edid.bin" failed (err=-22)` are caused by [1ed5df1](https://github.com/NixOS/nixpkgs/commit/1ed5df1e703135d2d6814a761ce67e6e8073af30) (and unrelated to kernel version bumps) With its revert, `applyWithKernelParameters = true;` works fine on my machine.

That's odd that commit is causing the error, since the kernel configs in that commit match what is set in my Archlinux partition (dual boot), and it loads edid_firmware (compressed) without issue. It must be failing in combination with some other options nixos is setting.

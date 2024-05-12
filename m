From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sun, 12 May 2024 10:52:17 +0000
Message-ID: <279789.c2106205288@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2106205288
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that errors like
`amdgpu 0000:e7:00.0: [drm] *ERROR* [CONNECTOR:111:DP-5] Requesting EDID firmware "edid/edid.bin" failed (err=-22)`
are caused by https://github.com/NixOS/nixpkgs/commit/1ed5df1e703135d2d6814a761ce67e6e8073af30 (and unrelated to kernel version bumps)
With its revert, `applyWithKernelParameters = true;` works fine on my machine.

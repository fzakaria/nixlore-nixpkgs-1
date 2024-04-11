From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Thu, 11 Apr 2024 03:30:39 +0000
Message-ID: <303074.c2048868966@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2048868966
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not enabling VPL but rather disabling MFX as that would remove support for older intel GPUs.

If there was VPL support for sufficiently old intel GPUs or if ffmpeg could be built with both VPL and MFX at the same time, we could enable VPL. Otherwise, you can always `ffmpeg.override { withVPL = true; withMFX = false; }` for yourself.

cc @evanrichter

From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 01 Dec 2024 15:52:53 +0000
Message-ID: <354936.c2509855886@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2509855886
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this with Intel iGPU (Gen11). For acceleration to work, I needed to add `intel-media-sdk` into `hardware.graphics.extraPackages`, whereas previously `intel-media-driver` and `intel-compute-runtime` (the latter for OpenCL features) were sufficient.

Transcoding works with both QSV and VAAPI options in Jellyfin, including HDR tonemapping and subtitle burn-in. Notes:
* There is currently a broader regression with OpenCL on Intel iGPUs affecting Jellyfin, see https://github.com/NixOS/nixpkgs/issues/356535 . The workaround is to use `intel-compute-runtime` from 24.05 (suggested in https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2492612489), which is what I did.
* The requirement for `intel-media-sdk` / `vpl-gpu-rt` should probably be documented somewhere. The official NixOS manual doesn't mention either of these at all in relevant sections (e.g. "GPU acceleration") , only `intel-compute-runtime` and `intel-media-driver`. In general it is often not obvious what combination of stuff to put in `extraPackages` to get all the HW accel stuff to work for the given hardware.
  * NB: nixos-hardware already implements logic for this, so there's that at least. https://github.com/NixOS/nixos-hardware/blob/fe01780d356d70fd119a19277bff71d3e78dad00/common/gpu/intel/default.nix#L64-L71

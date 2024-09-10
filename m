From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Tue, 10 Sep 2024 08:25:28 +0000
Message-ID: <303074.c2339999636@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2339999636
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu
FYI the [LibVPL](https://github.com/intel/libvpl) is just a loader that selects the appropriate runtime version automatically based on the generation of the Intel GPU - [MediaSDK runtime](https://github.com/Intel-Media-SDK/MediaSDK) for 10th Gen and older, and [VPL runtime](https://github.com/intel/vpl-gpu-rt) for 11th Gen and newer. To be compatible with both old and new GPUs, just make sure both runtimes are installed at the same time, which will not break anything.

Without VPL enabled, the `av1_qsv` hardware encoder in FFmpeg is not available.

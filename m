From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] linux_xanmod, linux_xanmod_latest: 2025-05-10
Date: Tue, 13 May 2025 12:17:14 +0000
Message-ID: <406665.c2876274964@nixpkgs.nixlore.dev>
In-Reply-To: <406665@nixpkgs.nixlore.dev>
References: <406665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406665#issuecomment-2876274964
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken and failed modules usually happen because they're outdated compared to the kernels and should be handled/updated by their maintainers. For instance, hydra is [failing to build 75 of the 91 failures](https://hydra.nixos.org/eval/1815192?filter=linuxPackages_xanmod&compare=1815179&full=) (Linux evaluation [1815192](https://hydra.nixos.org/eval/1815192) on 2025-05-10 20:23:52 (UTC), so before this Xanmod update has been merged in master). Searching further in the message above, it appears that 8 builds are failing for the Nvidia driver's lib32 (which either don't show up on Hydra or really broke from this change). I assume the 8 remaining modules really broke because of this.

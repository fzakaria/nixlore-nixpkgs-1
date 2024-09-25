From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Wed, 25 Sep 2024 20:21:44 +0000
Message-ID: <343774.c2375178627@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2375178627
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Linux kernel 6.11, we released a fix in our production branch release
550.120, which uses drm_fbdev_ttm_setup in place of drm_fbdev_generic_setup for
kernels 6.11 and above. A future release in the new feature branch will contain
this fix as well but we do not have a plan to make a release for this branch in
the near future. For reference, please feel free to extract production branch
release 550.120 and apply the changes to nvidia-drm as you see fit.

Our forum post detailing this: https://forums.developer.nvidia.com/t/drm-fbdev-wayland-presentation-support-with-linux-kernel-6-11-and-above/307920.

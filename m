From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 17 Mar 2025 04:58:42 +0000
Message-ID: <367695.c2728154545@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2728154545
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm still stuck with ["theMasterLibrary = list(masterLibraries" error in hipblaslt-gfx1030-6.3.3](https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2695325369), I have had some success and building the bridge from the other side... 

I've helped get [RX6000 series card fixed on tinygrad](https://github.com/tinygrad/tinygrad/issues/9363) (use tinygrad head from after Mar 8th) and then fixed [exo to properly to detect and do inference with all AMD cards](https://github.com/exo-explore/exo/pull/763).   This work was done inside a `rocm/dev-ubuntu-22.04` podman container...  Exo can't do broadcast discovery from containers, so still gotta get NixOS/ROCm to be able to do clustering of machines/GPUs for inference.

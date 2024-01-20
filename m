From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: remove nsight-systems from cuda 10
Date: Sat, 20 Jan 2024 00:53:06 +0000
Message-ID: <282170.c1901481921@nixpkgs.nixlore.dev>
In-Reply-To: <282170@nixpkgs.nixlore.dev>
References: <282170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282170#issuecomment-1901481921
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CUDA's nsight-systems comes with its own version of libstdc++.so that conflicts with stuff compiled against nixpkgs libstdc++, so lets remove it.

We should just delete that old libstdc++. Autopatchelf will automatically put the nixpkgs' newer one in DT_RUNPATH, and that'll just work because you can always build with the old libstdc++ and use the newer one at runtime

There have been several issues before regarding e.g. the qt and wayland libraries also vendored in nsight-systems. They were addressed ad hoc.


We're looking for a more sustainable way of getting rid of the libraries vendored by nvidia, cf. e.g. https://github.com/ConnorBaker/cuda-redist-find-features/issues/11

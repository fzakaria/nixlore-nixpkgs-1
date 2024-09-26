From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Thu, 26 Sep 2024 03:50:54 +0000
Message-ID: <342112.c2375810049@nixpkgs.nixlore.dev>
In-Reply-To: <342112@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#issuecomment-2375810049
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn’t realize the TensorFlow source build is out of date, so I’ve started poking at it but am indeed in hell right now. I think I can probably get it working, but am I right to assume that all the serious CUDA users will be using the binary TensorFlow package anyway and so it doesn’t hugely matter?

The binary package is alright, but there are still a few problems that make it less-than-ideal:

- Many derivations in Nixpkgs use `tensorflow` and not `tensorflow-bin`, requiring a Python overlay like `tensorflow = tensorflow-bin` to be manually added
- Nixpkgs config options like `cudaForwardCompat` and `cudaCapabilities` do not apply, leading to a larger package size that what is often necessary
- The binary package is not configurable, so things like XLA, GCP, NCCL and TensorRT support cannot be turned on or off
- On the Jetson side of things, NVIDIA do not provide a wide range of wheels. I'm using `tensorflow-bin` with Python 3.11 and 3.12, for example, which required manually building TensorFlow on Ubuntu first as NVIDIA only go up to 3.10.

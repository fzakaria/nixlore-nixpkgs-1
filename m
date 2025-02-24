From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_8: init at 12.8.0
Date: Mon, 24 Feb 2025 02:02:16 +0000
Message-ID: <384238.c2677292364@nixpkgs.nixlore.dev>
In-Reply-To: <384238@nixpkgs.nixlore.dev>
References: <384238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384238#issuecomment-2677292364
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the version in Nixpkgs uses https://github.com/ConnorBaker/cuda-redist-find-features, but I don’t remember/know if it works at the moment.

IIRC, some point over the last year there was a change in the manifest file format which necessitated some rewrite which I did here: [cuda-packages/pkgs/by-name/cu/cuda-redist at main · ConnorBaker/cuda-packages](https://github.com/ConnorBaker/cuda-packages/tree/main/pkgs/by-name/cu/cuda-redist). However, the files produced by that version aren’t compatible with the packaging infrastructure Nixpkgs currently has.

There are some notes in [nixpkgs/doc/languages-frameworks/cuda.section.md at master · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/cuda.section.md#adding-a-new-cuda-release-adding-a-new-cuda-release), but… well, they’re still a work in progress.

A note on CUDA 12.8: I started working on it for https://github.com/ConnorBaker/cuda-packages but pretty quickly rain into problems getting it working with onnxruntime. You’d need to build it from HEAD since they only recently fixed the build for CUDA 12.8. Unfortunately that doesn’t solve our problem because it relies on CUDA separate compilation, which has never worked within Nixpkgs. I decided to postpone troubleshooting 12.8 until I could land the work I’ve done in Nixpkgs.

Sorry I’ve not been able to help more; I really appreciate the time you all have been investing in improving the state of things. I do see it, I’m just exhausted in every sense of the word.

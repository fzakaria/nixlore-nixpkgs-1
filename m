From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: CUDA fixes
Date: Sun, 14 Apr 2024 22:02:32 +0000
Message-ID: <304069.rc1564948315@nixpkgs.nixlore.dev>
In-Reply-To: <304069.rc1564935698@nixpkgs.nixlore.dev>
References: <304069@nixpkgs.nixlore.dev> <304069.rc1564935698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304069#discussion_r1564948315
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix

Actually, thinking about it now, in onnxruntime `NIX_BUILD_CORES` is passed as `make -j` in the build. Not sure exactly how the make targets are set up, but wouldn't that hypothetically result in `NIX_BUILD_CORES` CUDA jobs each with `NIX_BUILD_CORES` threads?

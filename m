From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Wed, 10 Jul 2024 12:54:16 +0000
Message-ID: <324672.rc1672216673@nixpkgs.nixlore.dev>
In-Reply-To: <324672.patch.eb06541057f6@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev> <324672.patch.eb06541057f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#discussion_r1672216673
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix

> EDIT: even after relaxing deps nvcc complains about the gcc being too new when building vllm.

If you wish to fix this, pass `stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv` to `buildPythonPackage` in the vllm expression

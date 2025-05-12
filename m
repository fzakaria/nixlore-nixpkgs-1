From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.torch
Date: Mon, 12 May 2025 07:06:40 +0000
Message-ID: <405559.c2871149948@nixpkgs.nixlore.dev>
In-Reply-To: <405559@nixpkgs.nixlore.dev>
References: <405559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405559#issuecomment-2871149948
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `substituteInPlace` is failing:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/torch/source/default.nix#L334

The error message references this file which doesn't contain `/opt/rocm` in it:
https://github.com/pytorch/kineto/blob/fb36cce6dc3169aee003df30384f45a46fda8f4c/libkineto/CMakeLists.txt

References to `/opt/rocm` were removed Apr 26, 2024 w/ this commit:
https://github.com/pytorch/kineto/commit/a941f2ed79c2de9cd585a67b0ad34b88d03952d0

PyTorch w/ RoCM was previously marked as broken before that, so this `substituteInPlace` probably just needs to be dropped.

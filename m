From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_6: init at 12.6.0
Date: Mon, 17 Feb 2025 09:04:46 +0000
Message-ID: <377991.c2662469665@nixpkgs.nixlore.dev>
In-Reply-To: <377991@nixpkgs.nixlore.dev>
References: <377991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377991#issuecomment-2662469665
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

> Makes a lot of sense. Is there a compatibility list somewhere?

Torch builds against a wide range of versions, but only provides prebuilt binaries for (typically) three CUDA versions. We are experimenting with using Nix to build Python extensions for non-Nix systems (because Nix makes it so much easier to build against multiple versions, old glibc, etc.), but to support users on non-Nix systems we have to build for the CUDA versions that the Torch project provides precompiled wheels for. E.g.:

https://huggingface.co/kernels-community/activation/tree/main/build

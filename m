From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-arch: Failed to 'dlopen' libhsa-runtime64.so
Date: Sat, 28 Oct 2023 18:13:47 +0000
Message-ID: <263952.c1783888408@nixpkgs.nixlore.dev>
In-Reply-To: <263952@nixpkgs.nixlore.dev>
References: <263952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263952#issuecomment-1783888408
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I wonder if some of the core ROCm libs should be built with GCC and added to the ``clang-unwrapped``'s ``propagatedBuildInputs``.
Either that or add them to the ``clang`` cc.
For now, just add ``nixos#rocmPackages.rocm-runtime`` to the ``nix-shell`` command.

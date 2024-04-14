From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Sun, 14 Apr 2024 09:29:10 +0000
Message-ID: <278284.c2053981974@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2053981974
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro I think that this is more a NixOS issue than a nixpkgs one:

The package did not need to be modified to detect the GPU, it was the modification of the NixOS configuration `hardware.opengl.extraPackages`, to add packages to the OpenGL drivers, which allowed applications able to detect the GPU at runtime.

For other Linux distributions, where the Nix package is installed, I think that it should currently be able to detect the GPU (assuming that the drivers are properly configured on the distribution).

With a simple search in Github, there seems to be packages built differently depending on the GPU backend (e.g: [spla](https://github.com/NixOS/nixpkgs/blob/5d67f4277d84c14d2e098dfa524c37291ded8138/pkgs/by-name/sp/spla/package.nix), [vllm](https://github.com/NixOS/nixpkgs/blob/5d67f4277d84c14d2e098dfa524c37291ded8138/pkgs/development/python-modules/vllm/default.nix)), but they check the backend to change how the package is built.

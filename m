From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor vulkan errors on non-nixos distros
Date: Tue, 08 Dec 2026 09:09:19 +0000
Message-ID: <337761.c7511898036@nixpkgs.nixlore.dev>
In-Reply-To: <337761@nixpkgs.nixlore.dev>
References: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761#issuecomment-7511898036
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The described problem is not specific to zed-editor and not something we will address inside the package itself. Nixpkgs Linux applications search for GPU driver libraries in `/run/opengl-driver`, which does not exist on other Linux distributions by default. See https://github.com/NixOS/nixpkgs/issues/9415 for prior discussion surrounding this topic. Available workarounds for non-NixOS distributions are:

- https://github.com/nix-community/home-manager/blob/master/modules/targets/generic-linux/gpu/default.nix
- https://nix-community.github.io/home-manager/usage/gpu-non-nixos.html#sec-usage-gpu-non-nixos
- https://github.com/nix-community/nixGL

Particularly note the `targets.genericLinux.gpu` home-manager module and instructions for setting up the required `/run/opengl-driver` directory yourself in the home-manager docs, which might fix any problems you have with nixGL. (as it should make nixpkgs GPU applications work without wrapping them in nixGL).

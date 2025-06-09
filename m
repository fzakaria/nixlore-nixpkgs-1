From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Mon, 09 Jun 2025 22:04:44 +0000
Message-ID: <411809.c2957139971@nixpkgs.nixlore.dev>
In-Reply-To: <411809@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#issuecomment-2957139971
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should avoid `kernelPatches` in here. It will force a kernel compilation. I assume It won't be in the binary cache when you enable lg4ff. Even if it gets cached, it will be a waste of resources for such a small module.

Is it possible to pass the config arguments to new-lg4ff in `extraModulePackages` and handle them in `pkgs/os-specific/linux/new-lg4ff/default.nix` ?

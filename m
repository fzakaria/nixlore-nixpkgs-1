From: "lateef-k" <lateef-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.mlx
Date: Tue, 04 Feb 2025 06:57:05 +0000
Message-ID: <349991.c2633037542@nixpkgs.nixlore.dev>
In-Reply-To: <349991@nixpkgs.nixlore.dev>
References: <349991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349991#issuecomment-2633037542
X-GitHub-Login: lateef-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor 

I've explored the issue a bit. There is a few problems:
- The patch file is for an older version of the `mlx` library. The cmake file has been changed so the patch is no longer valid. For some reason the `mlx` was updated but the patch was never removed
- The `mlx` version specified requires the `nanobind` library to generate bindings which must be included in the native build input, it isn't right now. And there is a hard version constraint of `nanobind = 2.2.0` but the version in unstable nixpkgs is 2.2.4, so the
build should use its own version.
- `mlx` can be built to use the metal api which is preferable for performance reasons, but you need to manually download xcode and move it to the nix store so that `metallib` and the `metal` cli are available for the build. This step is optional, but good for performance.

Note for people googling the issue: This package is a dependency of [exo](https://github.com/exo-explore/exo) for apple silicon devices, so right now it's broken as well.

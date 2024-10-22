From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang uses old glibs without C++20 module support.
Date: Tue, 22 Oct 2024 15:35:57 +0000
Message-ID: <350358.c2429617632@nixpkgs.nixlore.dev>
In-Reply-To: <350358@nixpkgs.nixlore.dev>
References: <350358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350358#issuecomment-2429617632
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this to work I had to remove all the build tools from my flake, and run this command to use clang-tools along with libcxx.
```
nix-shell -E 'with import <nixpkgs>{}; llvmPackages.libcxxStdenv.mkDerivation { name = "build-env"; nativeBuildInputs = [ (llvmPackages.clang-tools.override { enableLibcxx = true; }) cmake ninja ]; }'
```

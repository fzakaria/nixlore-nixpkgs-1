From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 10 Jan 2024 06:11:39 +0000
Message-ID: <279952.c1884250238@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-1884250238
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure why `buildPlatform` and `hostPlatform` as seen in `cudaPackages.flags` (in the `isJetsonBuild` check) are both `x86_64-linux`, while in `backendStdenv` they're correctly marked as `x86_64-linux` and `aarch64-linux` respectively when trying to build things with `legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.cudaPackages.*`.

For reference, using the following Nixpkgs config on my `x86_64-linux` desktop when trying to cross-compile for Jetson:

```nix
{
  allowUnfree = true;
  allowBroken = false;
  cudaSupport = true;
  cudaCapabilities = ["8.7"];
}
```

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix multiplex builder isSupported check
Date: Fri, 19 Jan 2024 23:57:20 +0000
Message-ID: <281806.r1833975421@nixpkgs.nixlore.dev>
In-Reply-To: <281806@nixpkgs.nixlore.dev>
References: <281806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281806#pullrequestreview-1833975421
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes I see the regression.

```
❯ nix eval -f https://github.com/NixOS/nixpkgs/archive/a33557d1b95a8ec416c9c047723b5bb179b57d99.zip --argstr system aarch64-linux --arg config '{ cudaCapabilities = [ "6.2" ]; cudaEnableForwardCompat = false; cudaSupport = true; allowUnfree = true; }' -L cudaPackages.cudnn.src.url
"https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-8.9.7.29_cuda12-archive.tar.xz"
❯ nix eval -f . --argstr system aarch64-linux --arg config '{ cudaCapabilities = [ "6.2" ]; cudaEnableForwardCompat = false; cudaSupport = true; allowUnfree = true; }' -L cudaPackages.cudnn.src.url
"https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-aarch64/cudnn-linux-aarch64-8.9.5.30_cuda12-archive.tar.xz"
```

Probably introduced by the same commit where I added `builtins.sort preferable ...`. This is horrifying, we still need something much much much simpler in place of our selection logic, even after the recent refactors...

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>

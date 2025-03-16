From: "petrkozorezov" <petrkozorezov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Mar 2025 13:22:30 +0000
Message-ID: <367695.c2727415646@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2727415646
X-GitHub-Login: petrkozorezov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFYI

I tried to compile this PR on my computer, but I run a situation when OOM kills the build and I don't know how fix it because builder incorrectly overrides NIX_BUILD_CORES.

```
building /nix/store/1i96cvpzipx5lfk9dpqzdpymxr0vyk8n-composable_kernel-gemm_multiply_multiply-6.4.0-unstable-20241220 on 
Running phase: unpackPhase
unpacking source archive /nix/store/fyfkfr8rryvrhpxh748bxy5v44ii8wna-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Picked new core limit NIX_BUILD_CORES=16 based on available mem: 56 GB
fixing cmake files...
...
```

And later, building processes eat more than 64 Gb.

I don't know if such behavior was introduced by this PR or not, because it's not easy to check due to very long compilation time.

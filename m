From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: make python both a build and runtime dependency
Date: Thu, 15 Aug 2024 14:22:04 +0000
Message-ID: <321150.c2291363116@nixpkgs.nixlore.dev>
In-Reply-To: <321150@nixpkgs.nixlore.dev>
References: <321150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321150#issuecomment-2291363116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, @alyssais: this has consequences for netbsd and openbsd cross.  `nix` now fails with
```
error: Failed to evaluate python3-3.11.9: «unsupported»: is not available on the requested hostPlatform:
```

I just noticed by accident that jobs [fell off Hydra](https://hydra.nixos.org/eval/1808270#tabs-removed), but I'm not personally interested in netbsd or openbds.  Easy eval test e.g.:
```bash
nix eval -f pkgs/top-level/release-cross.nix x86_64-netbsd.nix.x86_64-linux.outPath
```

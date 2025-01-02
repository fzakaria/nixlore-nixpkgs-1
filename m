From: "henryrgithub" <henryrgithub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 02 Jan 2025 01:57:40 +0000
Message-ID: <367695.c2567221618@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2567221618
X-GitHub-Login: henryrgithub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably out of memory. :c
> 
> Setting --cores lower for the build might help. If you're not already using a target specific package set for your card using that might help.

Yep! Didn't expect that with 64GB (>61GB available), but here we are. 

This is what I'm doing to try and set my target:

```
          overlays = [
            (final: prev: {
              rocblas = prev.development.rocm-modules.6.rocblas.override {
                gpuTargets = [ "gfx1030"];
              };
              clr = prev.development.rocm-modules.6.rocblas.clr.override {
                gpuTargets = nixpkgs.lib.forEach[ "gfx1030"];
              };
})
];
```

Doesn't seem to be helping, and I keep seeing other targets popping up in the build process. I have to admit Nix isn't intuitive to me yet, and I suspect I'm not doing the overlays right. There are also 20 derivations with gpuTargets as an input, I only overlaid the two that currently have default arguments, I'm not sure if there are more packages I should be overlaying.

I'm rerunning the build now with max-jobs = 1, hopefully that's enough, but GZ's recent experience suggests it isn't.

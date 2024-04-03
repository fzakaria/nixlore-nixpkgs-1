From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-ai: fix missing libs for piper backend
Date: Wed, 03 Apr 2024 17:30:46 +0000
Message-ID: <300665.c2035186937@nixpkgs.nixlore.dev>
In-Reply-To: <300665@nixpkgs.nixlore.dev>
References: <300665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300665#issuecomment-2035186937
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running the tests at the monent and will report back.
I have a feature request orthogonal to this PR, would it be possible to have  `with_cublas ? false` become `with_cublas ? config.cudaSupport = true` ? 
for instance there is 
```
  libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix {
    inherit (config) cudaSupport;
  };
```

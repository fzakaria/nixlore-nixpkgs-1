From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Sat, 06 Apr 2024 06:17:41 +0000
Message-ID: <301780.c2040986053@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2040986053
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side note:
> 
> https://github.com/NixOS/nixpkgs/blob/534ff282fc62dddb26aaa16ae34e3ba8ac045b2d/pkgs/by-name/lo/local-ai/package.nix#L22-L26
> 
> probably can be relaxed based on `stdenv.hostPlatform`

I struggle with this approach, stdenv is to conservative. All modern CPUs have AVX. Without AVX enable, localai performance drop dramatically.
Deriving the flags from stdenv would cause an unusable default localai.

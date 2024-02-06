From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with opencl support)
Date: Tue, 06 Feb 2024 08:06:11 +0000
Message-ID: <286114.c1928974460@nixpkgs.nixlore.dev>
In-Reply-To: <286114@nixpkgs.nixlore.dev>
References: <286114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286114#issuecomment-1928974460
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to #272569, I will test that and report back.

The upstream package.nix uses:

```nix
{
  useBlas ? builtins.all (x: !x) [
    useCuda
    useMetalKit
    useOpenCL
    useRocm
    useVulkan
  ],
  ...
}: ...
```

So it seems blas conflicts with all other options. We might want to do that in the nixpkgs package too.

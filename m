From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Sat, 20 Jan 2024 23:28:17 +0000
Message-ID: <279927.c1902392940@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1902392940
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cuda driver version insufficient for cuda runtime ...

This just means you need to deploy a newer nvidia driver or build with older `cudaPackages`, such that `cudaRuntimeGetVersion() <= cudaDriverGetVersion()` (the former is `cudaPackages.cuda_cudart.version`)

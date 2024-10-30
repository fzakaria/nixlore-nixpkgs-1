From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Wed, 30 Oct 2024 14:55:21 +0000
Message-ID: <305891.c2447422107@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2447422107
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm 100%, sunshine with the `cudaSupport = true;` override DOES NOT compile with cuda support

```
sunshine> -- Found Boost: /nix/store/20z0miv70wbl9xvrx4nvq6krrhfl5942-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found version "1.81.0") found components: locale log filesystem program_options
sunshine> -- Looking for a CUDA compiler
sunshine> -- Looking for a CUDA compiler - NOTFOUND
```

This leads to massive slowdown on capable hardware, looking into the `overrideAttrs` to see what is missing, I suspect it's the `nvcc` compiler package.

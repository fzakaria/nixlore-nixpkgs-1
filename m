From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Fri, 01 Nov 2024 10:41:10 +0000
Message-ID: <272838.c2451672263@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2451672263
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update !

> Would you be able to compute the deps hash for CUDA-enabled `aarch64-linux`?

```
nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' --system aarch64-linux -A python311Packages.tensorflow
```
gives
```
error: cannot coerce a list to a string: [ "6.0" "6.1" "7.0" "7.5" "8.0" "8.6" "8.9" "9.0" ]
```

From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 15 Jan 2024 23:09:25 +0000
Message-ID: <272838.c1892858489@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1892858489
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zeuner Not sure if I'll solve all issues, but let's push it into the right direction on darwin: cudaCapabilities fails to evaluate, because `cudaPackagesGoogle` explodes when touched. This works:
> 
> ```
> , cudaCapabilities ? lib.optional (config.cudaSupport) cudaPackagesGoogle.cudaFlags.cudaCapabilities
> ```
> 
> next `python3.11-ml-dtypes-0.3.1` failing on `CustomFloatTest.testBetweenCustomTypes_bfloat16`: It looks like it should be [fixed in 0.3.2](https://github.com/jax-ml/ml_dtypes/releases/tag/v0.3.2), and I was hoping [jax-ml/ml_dtypes#129](https://github.com/jax-ml/ml_dtypes/pull/129) solves it, but applying it doesn't seem to do it unfortunately. Annoyingly, overriding the python module version doesn't change the version in the derivation name, so this is confusing - the 0.1.0 version comes up as 0.3.1 anyway.
> 
> Disabling tests with `disabledTests = ["testBetweenCustomTypes_bfloat16" "testPredicateUfunc_bfloat16"];` progresses the build. Upsteam confirms the warnings can be ignored ([jax-ml/ml_dtypes#47 (comment)](https://github.com/jax-ml/ml_dtypes/issues/47#issuecomment-1483821629))

Thanks! Fortunately, the `ml_dtypes` issue is only temporary, and shouldn't bother us in `2.15.0` (https://github.com/NixOS/nixpkgs/pull/278616) anymore.

From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 21:29:20 +0000
Message-ID: <363390.c2546836862@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2546836862
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CorbinWunderlich it does build successfully with
> 
> ```diff
> -  ] ++ lib.optional withNvenc "--with-nvenc";
> +  ] ++ lib.optional withNvenc ["--with-nvenc" "--without-cuda_kernels" "--without-cuda_rebuild"];
> ```
> 
> but I'm neither sure if the result is an actually working package, nor do I have hardware to test it.
> 
> You could try it if you have a minute. Do you need a hand building / using the changed version or if this does not solve the problem with the `src` problem you mentioned?

I know how to override packages, thanks for the offer though :) (the nixpkg I maintain is an override!). Unfortunately, it is not function due to ```Warning: failed to initialize NVML:
 RM has detected an NVML/RM version mismatch.``` This is probably due to not rebuilding the kernels, which would match their versions I assume.

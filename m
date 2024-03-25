From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Mon, 25 Mar 2024 15:24:44 +0000
Message-ID: <298567.rc1537783109@nixpkgs.nixlore.dev>
In-Reply-To: <298567.rc1536833584@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.rc1536833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1537783109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -16,6 +16,8 @@
>  , clblast
>  
>  , blasSupport ? builtins.all (x: !x) [ cudaSupport metalSupport openclSupport rocmSupport vulkanSupport ]
> +, openblas

not sure if it matters but going from openblas (ILP64) to blas (LP64) changes the integer size.

openblas -> ILP64
blas -> openblasCompat -> LP64  (i think openblasCompat is the provider)

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencv4: cuda: fix libstdc++ errors downstream, plus upkeep
Date: Thu, 02 Nov 2023 18:58:11 +0000
Message-ID: <265070.rc1380651782@nixpkgs.nixlore.dev>
In-Reply-To: <265070.rc1380639246@nixpkgs.nixlore.dev>
References: <265070@nixpkgs.nixlore.dev> <265070.rc1380639246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265070#discussion_r1380651782
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -37,7 +37,7 @@
>  , blas
>  , enableContrib ? true
>  
> -, enableCuda ? config.cudaSupport && stdenv.hostPlatform.isx86_64

https://github.com/NixOS/nixpkgs/commit/c4adeddb5f8e945517068968d06ea838b7c24bd3

> config.cudaSupport can be true and cudatoolkit doesn't work with i686,
> which can happen inside pkgsi686Linux wrapping.

OK, so this wasn't about aarch64 😅

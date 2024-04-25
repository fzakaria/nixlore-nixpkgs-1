From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.2.2 -> 2.3.0
Date: Thu, 25 Apr 2024 14:43:18 +0000
Message-ID: <306749.rc1579602839@nixpkgs.nixlore.dev>
In-Reply-To: <306749.rc1579558218@nixpkgs.nixlore.dev>
References: <306749@nixpkgs.nixlore.dev> <306749.rc1579558218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306749#discussion_r1579602839
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -109,7 +109,7 @@ in buildPythonPackage {
>      # torch-bin used to vendor CUDA. It still links against CUDA and MKL.
>      license = with licenses; [ bsd3 issl unfreeRedistributable ];
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    platforms = [ "aarch64-darwin" "aarch64-linux" "x86_64-darwin" "x86_64-linux" ];

It seems it can still theoretically be built for Intel Macs? Quite a bit of resistance to upstream's decision, we could still package it https://github.com/pytorch/pytorch/issues/114602#issuecomment-1957213622

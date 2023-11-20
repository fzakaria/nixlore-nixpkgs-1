From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 22:48:08 +0000
Message-ID: <268746.rc1399839916@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.395b7cc35b0f@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.395b7cc35b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399839916
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14126,7 +14122,6 @@ self: super: with self; {
>    };
>  
>    torchWithCuda = self.torch.override {
> -    magma = pkgs.magma-cuda-static;

I'm flip-flopping between being okay with this and the rocm variant gone from top level and not.
I am somewhat partial to doing a ``gpuBackend`` solution and keeping this and the equivalent on ``torchWithRocm`` here.

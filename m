From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Sat, 09 Nov 2024 03:57:20 +0000
Message-ID: <351782.rc1835268861@nixpkgs.nixlore.dev>
In-Reply-To: <351782.rc1835235508@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev> <351782.rc1835235508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1835268861
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/mk-darwin-check.nix b/pkgs/development/python-modules/torch/mk-darwin-check.nix
> @@ -0,0 +1,38 @@
> +{
> +  cudaPackages,
> +  libraries,
> +  pythonPackages,
> +}:
> +(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })

What do you think about this version? I made it to use writeShellApplcation and simply put the python script to separate file because it doesn't need any generated things from Nix side

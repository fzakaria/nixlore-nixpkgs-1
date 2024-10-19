From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Sat, 19 Oct 2024 08:49:23 +0000
Message-ID: <349547.rc1807249712@nixpkgs.nixlore.dev>
In-Reply-To: <349547.rc1806725317@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev> <349547.rc1806725317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#discussion_r1807249712
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-ocl/default.nix b/pkgs/development/python-modules/pytorch-ocl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  cmake,
> +  torch,
> +  ocl-icd,
> +  opencl-clhpp,
> +  sqlite,
> +  python,
> +}:
> +buildPythonPackage rec {

With this one I am not sure, I am still fairly new to nixpkgs, but here it was the same with the best practices that rec can lead to some infinite recursions, while the other can't. Not sure if there are some special cases for certain packages. 

Maybe you don't want to override the attributes of this one so it doesn't matter? 

It was just a suggestion I've seen other people make, and that was suggested in my recent prs

From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Thu, 22 Aug 2024 01:17:14 +0000
Message-ID: <334996.rc1726018319@nixpkgs.nixlore.dev>
In-Reply-To: <334996.rc1719814342@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.rc1719814342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1726018319
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -103,6 +106,10 @@ buildPythonPackage {
> 
>      pushd dist
> 
> +    for f in tensorflow-*+nv*.whl; do
> +      mv "$f" "$(sed -E 's/(nv[0-9]+)\.0*([0-9]+)/\1.\2/' <<< "$f")"

Done

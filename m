From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Fri, 16 Aug 2024 13:03:53 +0000
Message-ID: <334996.rc1719814342@nixpkgs.nixlore.dev>
In-Reply-To: <334996.patch.f2a4ee0a3e43@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.patch.f2a4ee0a3e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1719814342
X-GitHub-Login: SomeoneSerge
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

A comment explaining the pattern in English would be nice, maybe just an example `xxxx -> yyyy`

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sun, 12 Nov 2023 03:53:13 +0000
Message-ID: <266099.rc1390325893@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.290bc1fbe085@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.290bc1fbe085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390325893
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7119,6 +7119,11 @@ self: super: with self; {
>  
>    mutf8 = callPackage ../development/python-modules/mutf8 { };
>  
> +  mujoco = callPackage ../development/python-modules/mujoco {
> +    inherit (pkgs) mujoco;
> +    pythonVersion = python.version;

Ah I led you slightly astray. I was under the impression that `pythonVersion` was automatically passed as an argument to python module derivations, but it lives as `python.pythonVersion`. see eg [here](https://github.com/NixOS/nixpkgs/blob/67c0a676dd5e9998beb12d4f79ec44d676181802/pkgs/development/python-modules/torchvision/bin.nix#L16)

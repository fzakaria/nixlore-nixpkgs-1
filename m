From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sun, 14 Jan 2024 01:24:35 +0000
Message-ID: <275195.rc1451636054@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451550147@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451550147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1451636054
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -24,13 +26,19 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ glfw numpy ];
> +  propagatedBuildInputs = [
> +    absl-py
> +    etils
> +    glfw
> +    numpy
> +    pyopengl
> +  ];

Can't repro on `aarch64-linux` either with
```
$ nix build github:tmplt/nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.mujoco
```
Don't have the resources to try building the Python library; `pkgsCross` isn't in the binary cache.

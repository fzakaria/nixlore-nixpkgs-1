From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 17 Jan 2024 10:44:20 +0000
Message-ID: <275195.rc1455217060@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451550147@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451550147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1455217060
X-GitHub-Login: GaetanLepage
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

Removing them indeed breaks it:
```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mujoco-3.1.1-cp311-cp311-linux_x86_64.whl
  - absl-py not installed
  - etils not installed
  - pyopengl not installed
```

And I still can't build at all on `aarch64-linux` I am using the nix-community builder and get [this message](https://github.com/NixOS/nixpkgs/pull/275195/files#r1451628196)

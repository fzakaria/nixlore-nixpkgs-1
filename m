From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sun, 14 Jan 2024 01:00:45 +0000
Message-ID: <275195.rc1451633988@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451550147@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451550147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1451633988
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

Cannot repro on `x86_64-linux` with https://github.com/tmplt/nixpkgs/commit/c480fd6bca1de0ed0ce3a7b089ff891c2f28ee78; but the python dep additions are ok: I get the same build error without them.

Are you getting this on a native `aarch64-linux` system or are you cross compiling?

From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 17:32:36 +0000
Message-ID: <266099.rc1385298292@nixpkgs.nixlore.dev>
In-Reply-To: <266099@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385298292
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24082,7 +24082,14 @@ with pkgs;
> [...]
> +  mujoco =
> +    (import ../applications/science/robotics/mujoco {
> +    inherit cmake fetchFromGitHub fetchFromGitLab git libGL stdenv xorg fetchpatch
> +      SDL2 glm spdlog cereal_1_3_2 eigen lib fetchPypi abseil-cpp python3;
> +    inherit (python3Packages) buildPythonPackage setuptools setuptools-scm wheel pybind11;
> +    glfw-lib = glfw;
> +    glfw = python3Packages.glfw;
> +    }).mujoco;

How can I simplify this? An argument-less `callPackage` did not work as expected.

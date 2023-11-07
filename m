From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 17:32:46 +0000
Message-ID: <266099.rc1385298484@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.290bc1fbe085@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.290bc1fbe085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385298484
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7119,6 +7119,15 @@ self: super: with self; {
> [...]
> +  mujoco =
> +    (import ../applications/science/robotics/mujoco {
> +      inherit (pkgs) cmake fetchFromGitHub fetchFromGitLab git libGL stdenv xorg fetchpatch
> +        SDL2 glm spdlog cereal_1_3_2 eigen lib fetchPypi abseil-cpp python3;
> +      inherit (self)  buildPythonPackage setuptools setuptools-scm wheel pybind11;
> +      glfw-lib = glfw;
> +      glfw = self.glfw;
> +    }).python-bindings;

ditto.

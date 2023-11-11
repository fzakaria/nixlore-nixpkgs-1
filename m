From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sat, 11 Nov 2023 11:48:21 +0000
Message-ID: <266099.rc1390212275@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1387388600@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1387388600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390212275
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  env.MUJOCO_PATH = "${mujoco}";
> +  env.MUJOCO_PLUGIN_PATH = "${mujoco}/lib";
> +
> +  preConfigure =
> +    # Use system packages for pybind, glfw
> +    ''
> +      sed -i '185s/.*/  ON/' mujoco/CMakeLists.txt # pybind
> +      sed -i '79s/.*/  ON/'  mujoco/simulate/cmake/SimulateDependencies.cmake # glfw

I'm bad at multi-line regex and we're flipping only two `OFF`s to `ON`s.

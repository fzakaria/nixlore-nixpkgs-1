From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 01:48:49 +0000
Message-ID: <266099.rc1387388600@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387388600
X-GitHub-Login: samuela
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

Using line numbers here strikes me as less robust than textual find-and-replace, eg with `substituteInPlace`. Line numbers are apt to change more frequently than the text we're searching for. Is there a reason not to do find/replace here?

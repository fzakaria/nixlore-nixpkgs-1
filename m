From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 01:50:48 +0000
Message-ID: <266099.rc1387389625@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1385713450@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1385713450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387389625
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeBuildInputs = with python3Packages; [ cmake setuptools ];
> +  dontUseCmakeConfigure = true;
> +  buildInputs = [
> +    mujoco
> +
> +    # non-numerical
> +    python3Packages.pybind11
> +    python3Packages.glfw

also i think we can remove glfw since it's already included in `propagatedBuildInputs`

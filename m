From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Wed, 08 Nov 2023 18:24:53 +0000
Message-ID: <266099.rc1387037388@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387037388
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    python3Packages.glfw
> +    glfw
> +  ];
> +  propagatedBuildInputs = [
> +    # explicit, so that system package is not chosen
> +    python3Packages.glfw
> +
> +    python3Packages.numpy

```suggestion
    glfw
    numpy
```

`python3Packages` should take precedence over `pkgs` when using them as arguments in `python-modules/` derivations

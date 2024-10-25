From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch3d: init at 0.7.8
Date: Fri, 25 Oct 2024 16:46:14 +0000
Message-ID: <351186.rc1817033480@nixpkgs.nixlore.dev>
In-Reply-To: <351186.patch.08f5ff787f73@nixpkgs.nixlore.dev>
References: <351186@nixpkgs.nixlore.dev> <351186.patch.08f5ff787f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351186#discussion_r1817033480
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch3d/default.nix b/pkgs/development/python-modules/pytorch3d/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +        import pytorch3d.transforms as p3dt
> +
> +        M = p3dt.random_rotations(n=10, device="cuda")
> +        assert "cuda" in M.device.type
> +        angles = p3dt.matrix_to_euler_angles(M, "XYZ")
> +        assert "cuda" in angles.device.type
> +        assert angles.shape == (10, 3), angles.shape
> +        print(angles)

So the test worked even without `FORCE_CUDA=1`. Pytorch3d must be falling back to pure python/pure pytorch mode without fused kernels or something like that?

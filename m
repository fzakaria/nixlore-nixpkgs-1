From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch3d: init at 0.7.8
Date: Fri, 25 Oct 2024 15:41:49 +0000
Message-ID: <351186.r2395633217@nixpkgs.nixlore.dev>
In-Reply-To: <351186@nixpkgs.nixlore.dev>
References: <351186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351186#pullrequestreview-2395633217
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a nixos-unstable cuda host to test on, but i based this on `saxpy` which you showed me yesterday:

```nix
  passthru.gpuCheck = pytorch3d.overrideAttrs (_: {
    requiredSystemFeatures = [ "cuda" ];
    doInstallCheck = true;
    postInstallCheck = ''
      python -c '
        import pytorch3d.transforms as p3dt

        M = p3dt.random_rotations(n=10, device="cuda")
        assert "cuda" in M.device.type
        angles = p3dt.matrix_to_euler_angles(M, "XYZ")
        assert "cuda" in angles.device.type
        assert angles.shape == (10, 3), angles.shape
        print(angles)
      '
    '';
  });
```

I believe you also had a cuda python test runner, but i didn't find it with a grep.

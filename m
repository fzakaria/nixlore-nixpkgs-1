From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Mon, 12 Feb 2024 09:20:38 +0000
Message-ID: <287914.rc1485907863@nixpkgs.nixlore.dev>
In-Reply-To: <287914.rc1485429839@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.rc1485429839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1485907863
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --replace "/opt/rocm/lib/libamdhip64.so" "${rocmPackages.clr}/lib/libamdhip64.so"
> +    substituteInPlace gpuctypes/hip.py \
> +      --replace "/opt/rocm/lib/libhiprtc.so" "${rocmPackages.clr}/lib/libhiprtc.so"
> +  '';
> +
> +  pythonImportsCheck = [ "gpuctypes" ];
> +
> +  # All tests require a GPU to work. This is not possible in the sandbox.

We tried to run the OpenCL ones but got runtime error... Do you think that `test_hip.py` has better chances ?

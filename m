From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Sun, 11 Feb 2024 02:32:39 +0000
Message-ID: <287914.rc1485429839@nixpkgs.nixlore.dev>
In-Reply-To: <287914.patch.b7bcf94a708c@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.patch.b7bcf94a708c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1485429839
X-GitHub-Login: wozeparrot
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

This isn't quite true, since a lot of the tests can be run with a different backend, like "CLANG", "LLVM", or "CPU"

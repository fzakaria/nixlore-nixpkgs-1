From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Tue, 02 Jan 2024 04:25:15 +0000
Message-ID: <278187.rc1439146706@nixpkgs.nixlore.dev>
In-Reply-To: <278187.patch.17fd05594af9@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev> <278187.patch.17fd05594af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#discussion_r1439146706
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postPatch = ''
> +    # patch correct path to opencl
> +    substituteInPlace gpuctypes/opencl.py --replace "ctypes.util.find_library('OpenCL')" "'${ocl-icd}/lib/libOpenCL.so'"
> +
> +    # patch correct path to hip
> +    substituteInPlace gpuctypes/hip.py --replace "/opt/rocm/lib/libamdhip64.so" "${rocmPackages.clr}/lib/libamdhip64.so"
> +    substituteInPlace gpuctypes/hip.py --replace "/opt/rocm/lib/libhiprtc.so" "${rocmPackages.clr}/lib/libhiprtc.so"

I wrote this mainly as a test so it doesn't fully work yet. Need to patch header includes as well.

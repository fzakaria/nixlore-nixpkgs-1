From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Tue, 27 Feb 2024 07:09:55 +0000
Message-ID: <287914.rc1503737777@nixpkgs.nixlore.dev>
In-Reply-To: <287914.rc1493532158@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.rc1493532158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1503737777
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ''
> +  # hipGetDevicePropertiesR0600 is a symbol from rocm-6. We are currently at rocm-5.
> +  # We are not sure that this works. Remove when rocm gets updated to version 6.
> +  + lib.optionalString rocmSupport ''
> +    substituteInPlace gpuctypes/hip.py \
> +      --replace "/opt/rocm/lib/libamdhip64.so" "${rocmPackages.clr}/lib/libamdhip64.so" \
> +      --replace "/opt/rocm/lib/libhiprtc.so" "${rocmPackages.clr}/lib/libhiprtc.so" \
> +      --replace "hipGetDevicePropertiesR0600" "hipGetDeviceProperties"

I've ran into issues with just patching it like this, the patch is slightly more complicated since the `hipDeviceProp_t` struct changes between rocm 5 and rocm 6, which is why they have the R0600 suffix. I've patched it by just adding the autogenned struct from rocm 5 and replacing `hipDeviceProp_tR0600` with `hipDeviceProp_t`

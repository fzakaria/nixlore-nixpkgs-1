From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Thu, 07 Mar 2024 06:10:34 +0000
Message-ID: <287914.rc1515596191@nixpkgs.nixlore.dev>
In-Reply-To: <287914.rc1493532158@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.rc1493532158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1515596191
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

Currently I'm running this patch: https://github.com/wozeparrot/tinygrad-nix/blob/main/hip.patch, but this is against tinygrad master where gpuctypes is no longer used but the patch should apply to gpuctypes as well.

> By the way, if you've got access to amd hardware, could you maybe run the tests?

Yea I can give running the tests a try.

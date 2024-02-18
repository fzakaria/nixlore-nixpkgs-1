From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Sun, 18 Feb 2024 15:26:03 +0000
Message-ID: <287914.rc1493789118@nixpkgs.nixlore.dev>
In-Reply-To: <287914.rc1493532158@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.rc1493532158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1493789118
X-GitHub-Login: SomeoneSerge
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

@NixOS/rocm-maintainers could you actually please test this? We've no idea if this works. We could mark this as `broken = rocmSupport` but then we'll most likely never find out if it works because nobody would care to override and test it...

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 17:13:37 +0000
Message-ID: <346947.rc1795825693@nixpkgs.nixlore.dev>
In-Reply-To: <346947.patch.7d5f19a3545d@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.patch.7d5f19a3545d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1795825693
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -156,6 +156,14 @@ if [ -z "${NIX_CC_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
> [...]
>  
> +# Only add darwin min version flag and set up `DEVELOPER_DIR` if a default darwin min version is set,
> +# which is a signal that we're targeting darwin. (Copied from add-flags in libc but tailored for Swift).
> +if [ "@darwinMinVersion@" ]; then
> +    # Make sure the wrapped Swift compiler can find the overlays in the SDK.
> +    NIX_SWIFTFLAGS_COMPILE+=" -I $SDKROOT/usr/lib/swift"
> +    NIX_LDFLAGS_@suffixSalt@+=" -L $SDKROOT/usr/lib/swift"
> +fi

Would it make sense to use the hook in `wrapper/default.nix` and then copy the variable from the hook here?

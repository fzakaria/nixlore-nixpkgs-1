From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lact: fix opencl support
Date: Wed, 28 May 2025 20:45:21 +0000
Message-ID: <411886.rc2112720989@nixpkgs.nixlore.dev>
In-Reply-To: <411886.patch.ded3843eaced@nixpkgs.nixlore.dev>
References: <411886@nixpkgs.nixlore.dev> <411886.patch.ded3843eaced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411886#discussion_r2112720989
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -62,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        }"
>        "-C link-arg=-Wl,--add-needed,${vulkan-loader}/lib/libvulkan.so"
>        "-C link-arg=-Wl,--add-needed,${libdrm}/lib/libdrm.so"
> +      "-C link-arg=-Wl,--add-needed,${ocl-icd}/lib/libOpenCL.so"

this is probably not needed, lact detects opencl just fine with the patchelf rpath change, but I still added it as a precaution, thoughts @alyssais?

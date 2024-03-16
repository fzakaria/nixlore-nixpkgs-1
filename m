From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: clean up derivation
Date: Sat, 16 Mar 2024 18:03:12 +0000
Message-ID: <295856.rc1527209869@nixpkgs.nixlore.dev>
In-Reply-To: <295856.rc1527186733@nixpkgs.nixlore.dev>
References: <295856@nixpkgs.nixlore.dev> <295856.rc1527186733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295856#discussion_r1527209869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -49,106 +59,113 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --replace-fail '$(git rev-parse HEAD)' ${finalAttrs.src.rev}
> -    # Use the SPIRV-Cross packaged in nixpkgs instead of one built specifically for MoltenVK.
> -    substituteInPlace MoltenVK/MoltenVK.xcodeproj/project.pbxproj \
> -      --replace-fail SPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross SPIRV_CROSS_NAMESPACE_OVERRIDE=spirv_cross
> +
> +    # Modify MoltenVK Xcode projects to build with xcbuild and dependencies from nixpkgs
> +    for proj in MoltenVK MoltenVKShaderConverter; do
> +      sed -E -i "$proj/$proj.xcodeproj/project.pbxproj" -e '/(children|files) = /,/;/{/xcframework/d}'

maybe just a comment like this is sufficient.
`# remove lines tagged with xcframework located in files or children blocks`
tho maybe redundant to some.

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: clean up derivation
Date: Sat, 16 Mar 2024 17:13:06 +0000
Message-ID: <295856.rc1527203437@nixpkgs.nixlore.dev>
In-Reply-To: <295856.rc1527186733@nixpkgs.nixlore.dev>
References: <295856@nixpkgs.nixlore.dev> <295856.rc1527186733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295856#discussion_r1527203437
X-GitHub-Login: reckenrode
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

I can update to make the order consistent. I can also make it clear why it’s deleting those lines.

MoltenVK builds its dependencies as xcframeworks then references them in the project. Aside from wanting to use dependencies from nixpkgs instead, we have no way of building xcframeworks. Previously, the MoltenVK derivation patched out the xcframework dependencies, but the Xcode projects have changed the last few versions (invalidating the patches). I replaced the patches with a script to avoid having to recreate the patch every release.

The basic format of this section looks like:

```
files = (
    DCFD7F812A45BDA0007BBBF7 /* SPIRVTools.xcframework in Frameworks */,
    DCFD7F822A45BDA0007BBBF7 /* SPIRVCross.xcframework in Frameworks */,
    DCFD7F832A45BDA0007BBBF7 /* glslang.xcframework in Frameworks */,
);
```

The sed script is deleting lines with xcframeworks that are found in the address ranges corresponding to those delimiters. I’m not deleting them unconditionally because I don’t know what else mentions them and don’t want to risk corrupting the file just to remove a few dependencies.

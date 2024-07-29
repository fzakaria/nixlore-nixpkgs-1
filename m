From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Mon, 29 Jul 2024 22:54:52 +0000
Message-ID: <330252.rc1696054622@nixpkgs.nixlore.dev>
In-Reply-To: <330252.patch.f0c1ce4dc8d4@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev> <330252.patch.f0c1ce4dc8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#discussion_r1696054622
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -66,7 +67,9 @@ stdenv.mkDerivation rec {
>      })
>      # Fix detection of NEON (and armv6 build) :
>      ./fix-neon-detection.patch
> -  ];
> +  ]

alternatively just remove `.endfunc` and `.func`. they have no effect on the assembled code anyway as they are pseudo ops related to symbol generation. one can verify this by assembling with gas adding and removing the ops. 

```diff
diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 7f44834d4867..0a338e326c0a 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation rec {
     substituteInPlace cmake/Version.cmake \
       --replace "unknown" "${version}" \
       --replace "0.0" "${version}"
+
+    sed -i '/\.\(end\)\?func/d' common/aarch64/asm.S
   ''
   # There is broken and complicated logic when setting X265_LATEST_TAG for
   # mingwW64 builds. This bypasses the logic by setting it at the end of the

```

verified with above patch aarch64 builds
```
nix-build -A pkgsCross.aarch64-multiplatform.pkgsLLVM.x265
```

verified that object file doesn't change when built with or without the pseudo opt on  `pkgsCross.aarch64-multiplatform.x265`
```
$ md5sum x265_3.5/source/build/asm.S.o
979d31ea80cc224510c837a85a790326  x265_3.5/source/build/asm.S.o
# edit source/common/aarch64/asm.S to remove .endfunc/.func and then runPhase buildPhase
$ md5sum x265_3.5/source/build/asm.S.o 
979d31ea80cc224510c837a85a790326  x265_3.5/source/build/asm.S.o
```

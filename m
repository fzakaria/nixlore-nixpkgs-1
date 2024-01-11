From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Thu, 11 Jan 2024 10:56:44 +0000
Message-ID: <279952.c1886868548@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-1886868548
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been discussed elsewhere that PR #275947 could help with current build issues (nvcc fails because `autopatchElf` is unable to find libstdc++). I tried to merge the two and cross-compile nvcc for aarch64 on an x86_64 machine
 (`.#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.cudaPackages.cuda_nvcc`): it doesn't fail on autopatchElf, but it doesn't build either, see attached logs.

For the record, I'm able to cross-compile NVCC on this PR with the following (stupid monkey)-patch:

```diff
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 371389df427b..53d732432ecd 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -5,6 +5,7 @@ declare -a extraAutoPatchelfLibs
 
 gatherLibraries() {
     autoPatchelfLibs+=("$1/lib")
+    autoPatchelfLibs+=("$1/aarch64-unknown-linux-gnu/lib")
 }
 
 # shellcheck disable=SC2154
```

This is of course ad-hoc, and the issue is to find a clean way to get the same effect.

[gcc-aarch64.log](https://github.com/NixOS/nixpkgs/files/13902099/gcc-aarch64.log)

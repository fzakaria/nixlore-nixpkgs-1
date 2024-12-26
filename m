From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross
Date: Thu, 26 Dec 2024 10:26:05 +0000
Message-ID: <367690.c2562414066@nixpkgs.nixlore.dev>
In-Reply-To: <367690@nixpkgs.nixlore.dev>
References: <367690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367690#issuecomment-2562414066
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the https://patchwork.kernel.org/project/linux-riscv/patch/mvm5xq44bqh.fsf@suse.de/ fix native and cross builds for riscv64, tested using this diff:

```diff
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 88ec301bc356..9fec63c2ff9e 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   linuxHeaders,
   buildPackages,
   libopcodes,
@@ -25,6 +26,13 @@ stdenv.mkDerivation rec {
   patches = [
     # fix unknown type name '__vector128' on ppc64le
     ./include-asm-types-for-ppc64le.patch
+    # fix build for riscv64
+    (fetchpatch {
+      # tools: add forwarding header for arch/riscv/include/asm/fence.h
+      # https://patchwork.kernel.org/project/linux-riscv/patch/mvm5xq44bqh.fsf@suse.de/
+      url = "https://patchwork.kernel.org/project/linux-riscv/patch/mvm5xq44bqh.fsf@suse.de/raw/";
+      hash = "sha256-xFLwWuuymim5m8UjZDOeH9KSOqbL6Nv7frasuCaMpnM=";
+    })
   ];

   depsBuildBuild = [ buildPackages.stdenv.cc ];
```

Patches mentioned [here](https://patchwork.kernel.org/project/linux-riscv/patch/mvm5xq44bqh.fsf@suse.de/#26117593) aren't fixing the cross builds...

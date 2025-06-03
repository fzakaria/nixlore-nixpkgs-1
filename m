From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Tue, 03 Jun 2025 09:17:37 +0000
Message-ID: <399014.c2934302928@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2934302928
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would you suggest? Exclude riscv entirely for the leaf-pointer flag for now? Do some sort of versionAtLeast stdenv.cc.version "15.1"?

We probably need new bootstrap tools with gcc15 to make it work on riscv64-linux
I'm testing building stdenv with this patch, but it will take a while
```diff
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 4758411773b4..88ea104dab5d 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -804,7 +804,7 @@ stdenvNoCC.mkDerivation {
     # Do not prevent omission of framepointers on x86 32bit due to the small
     # number of general purpose registers. Keeping EBP available provides
     # non-trivial performance benefits.
-    + optionalString (!targetPlatform.isx86_32) ''
+    + optionalString (!targetPlatform.isx86_32 && !targetPlatform.isRiscV) ''
       echo " -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer " >> $out/nix-support/cc-cflags-before
     ''
```

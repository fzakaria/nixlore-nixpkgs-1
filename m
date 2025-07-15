From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] kexec-tools: fix static build
Date: Tue, 15 Jul 2025 10:58:32 +0000
Message-ID: <425387.patch.bc884bc5f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/bc884bc5f6a06f4133eb2a8ab3430e08bf1f3b03
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the comment in kexec-tools source, `ZSTD_isFrame` is a

```c
/*
 * Reimplementation of private function available if zstd is
 * statically linked. Remove when it becomes public.
 */
```

This patch pulls in a fix that allows for these duplicate symbols to
link successfully.
---
 pkgs/by-name/ke/kexec-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index 3ad5fd9ca07f..4b84a4a731ea 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
       url = "https://raw.githubusercontent.com/void-linux/void-packages/6c1192cbf166698932030c2e3de71db1885a572d/srcpkgs/kexec-tools/patches/ppc64-elfv2.patch";
       sha256 = "19wzfwb0azm932v0vhywv4221818qmlmvdfwpvvpfyw4hjsc2s1l";
     })
+    # Fix for static builds, will likely be removable on the next release
+    (fetchpatch {
+      url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/patch/?id=daa29443819d3045338792b5ba950ed90e79d7a5";
+      hash = "sha256-Nq5HIcLY6KSvvrs2sbfE/vovMbleJYElHW9AVRU5rSA=";
+    })
   ] ++ lib.optional (stdenv.hostPlatform.useLLVM or false) ./fix-purgatory-llvm-libunwind.patch;
 
   hardeningDisable = [

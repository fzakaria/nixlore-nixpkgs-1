From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.systems.examples: add aarch64-w64-mingw32
Date: Fri, 16 Aug 2024 09:09:02 +0000
Message-ID: <335067.patch.b5bf8e3fc7ec@nixpkgs.nixlore.dev>
In-Reply-To: <335067@nixpkgs.nixlore.dev>
References: <335067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335067/commits/b5bf8e3fc7ecb579fc9a30484bcb31554d28b076
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 5059f6e0c838..20f96f0849d1 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -325,6 +325,13 @@ rec {
     libc = "ucrt"; # This distinguishes the mingw (non posix) toolchain
   };
 
+  # LLVM-based mingw-w64 for ARM
+  ucrtAarch64 = {
+    config = "aarch64-w64-mingw32";
+    libc = "ucrt";
+    useLLVM = true;
+  };
+
   # BSDs
 
   x86_64-freebsd = {

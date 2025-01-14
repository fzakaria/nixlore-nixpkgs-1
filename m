From: "div72" <noreply@div72.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] _9base: format package.nix
Date: Tue, 14 Jan 2025 05:37:51 +0000
Message-ID: <373641.patch.1453ffc01435@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/1453ffc01435d1fae77a9d6619a0df06dd8f53be
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d17072281932871307166013dcbe7e2866c99309)
---
 pkgs/by-name/_9/_9base/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index f6595fe5fdef..02aa841117af 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -40,19 +40,17 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
   strictDeps = true;
   nativeBuildInputs = [ pkg-config ];
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      # workaround build failure on -fno-common toolchains like upstream
-      # gcc-10. Otherwise build fails as:
-      #   ld: diffio.o:(.bss+0x16): multiple definition of `bflag'; diffdir.o:(.bss+0x6): first defined here
-      "-fcommon"
-      # hide really common warning that floods the logs:
-      #   warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
-      "-D_DEFAULT_SOURCE"
-      # error: call to undeclared function 'p9mbtowc'; ISO C99 and later do not support implicit function declarations
-      "-Wno-error=implicit-function-declaration"
-    ]
-  );
+  env.NIX_CFLAGS_COMPILE = toString ([
+    # workaround build failure on -fno-common toolchains like upstream
+    # gcc-10. Otherwise build fails as:
+    #   ld: diffio.o:(.bss+0x16): multiple definition of `bflag'; diffdir.o:(.bss+0x6): first defined here
+    "-fcommon"
+    # hide really common warning that floods the logs:
+    #   warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
+    "-D_DEFAULT_SOURCE"
+    # error: call to undeclared function 'p9mbtowc'; ISO C99 and later do not support implicit function declarations
+    "-Wno-error=implicit-function-declaration"
+  ]);
   env.LDFLAGS = lib.optionalString enableStatic "-static";
   makeFlags = [
     "PREFIX=${placeholder "out"}"

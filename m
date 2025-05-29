From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: patch CVE-2025-4947 for WolfSSL backend
Date: Thu, 29 May 2025 05:27:32 +0000
Message-ID: <411968.patch.9156a44f5880@nixpkgs.nixlore.dev>
In-Reply-To: <411968@nixpkgs.nixlore.dev>
References: <411968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411968/commits/9156a44f58809f8fe29487bad50494d45b87e209
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://curl.se/docs/CVE-2025-4947.html
- https://www.openwall.com/lists/oss-security/2025/05/28/4

Note that the patch for CVE-2025-5025 fails to apply and will take some
refactoring to fix:

- https://curl.se/docs/CVE-2025-5025.html
- https://www.openwall.com/lists/oss-security/2025/05/28/5

Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 21db980e6f6bb129fd973cb247702e6d1ecdf279)
---
 pkgs/by-name/cu/curlMinimal/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 9bd540d80867..cbedaf5d9c48 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -98,6 +98,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A0Hx7ZeibIEauuvTfWK4M5VnkrdgfqPxXQAWE8dt4gI=";
   };
 
+  patches = lib.optionals wolfsslSupport [
+    (fetchpatch {
+      # https://curl.se/docs/CVE-2025-4947.html backported to 8.13. Remove when version is bumped to 8.14.
+      # Note that this works since fetchpatch uses curl, but does not use WolfSSL.
+      name = "curl-CVE-2025-4947.patch";
+      url = "https://github.com/curl/curl/commit/a85f1df4803bbd272905c9e7125.diff";
+      hash = "sha256-zxwcboJwHjpcVciJXoCiSLrkAi0V9GtSEBf14V6cfvQ=";
+
+      # All the test patches fail to apply (seemingly, they were added for 8.14)
+      includes = [ "lib/vquic/vquic-tls.c" ];
+
+      postFetch = ''
+        substituteInPlace $out --replace-fail "ctx->wssl.ssl" "ctx->wssl.handle"
+      '';
+    })
+  ];
+
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
   postPatch = ''
@@ -299,6 +316,11 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     # Fails to link against static brotli or gss
     broken = stdenv.hostPlatform.isStatic && (brotliSupport || gssSupport);
+    knownVulnerabilities = lib.optionals wolfsslSupport [
+      # wolfssl.c has been refactored in between 8.12.1 and this patch:
+      # https://github.com/curl/curl/commit/e1f65937a96a451292e92313396.diff
+      "CVE-2025-5025"
+    ];
     pkgConfigModules = [ "libcurl" ];
     mainProgram = "curl";
   };

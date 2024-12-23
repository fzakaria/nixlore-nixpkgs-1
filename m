From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cpptrace: enable tests
Date: Mon, 23 Dec 2024 11:23:01 +0000
Message-ID: <367612.patch.986c08a67119@nixpkgs.nixlore.dev>
In-Reply-To: <367612@nixpkgs.nixlore.dev>
References: <367612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367612/commits/986c08a67119873385dcff4623f025208f73ccb4
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpptrace/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpptrace/package.nix b/pkgs/by-name/cp/cpptrace/package.nix
index b94164b72fed..04d83a1ed03c 100644
--- a/pkgs/by-name/cp/cpptrace/package.nix
+++ b/pkgs/by-name/cp/cpptrace/package.nix
@@ -23,6 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JBgus66duh+a8Cr1NubNsMHE7CP13uML8DTgXW9jwIc=";
   };
 
+  postPatch = ''
+    # https://www.github.com/jeremy-rifkin/cpptrace/pull/196
+    substituteInPlace test/unit/stacktrace.cpp --replace-fail \
+        "#define CPPTRACE_FORCE_INLINE [[gnu::always_inline]]" \
+        "#define CPPTRACE_FORCE_INLINE [[gnu::always_inline]] static"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -40,9 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   checkInputs = [ gtest ];
-
-  # Unit tests are flaky and hard to get right.
-  doCheck = false;
+  doCheck = true;
 
   passthru = {
     updateScript = nix-update-script { };

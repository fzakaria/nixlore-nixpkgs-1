From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4: fix darwin build
Date: Mon, 06 Jan 2025 18:41:56 +0000
Message-ID: <371520.patch.64646c982c9c@nixpkgs.nixlore.dev>
In-Reply-To: <371520@nixpkgs.nixlore.dev>
References: <371520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371520/commits/64646c982c9cc5fbbfc9991cb182b5b0ff779bd8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/p4/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
index 9bca47e60892..3dd91492e904 100644
--- a/pkgs/applications/version-management/p4/default.nix
+++ b/pkgs/applications/version-management/p4/default.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation (finalAttrs: rec {
     sha256 = "sha256-6+DOJPeVzP4x0UsN9MlZRAyusapBTICX0BuyvVBQBC8=";
   };
 
+  postPatch = lib.optionals stdenv.hostPlatform.isDarwin ''
+    # same error as https://github.com/pocoproject/poco/issues/4586
+    substituteInPlace zlib/zutil.h \
+      --replace-fail '#if defined(MACOS) || defined(TARGET_OS_MAC)' '#if defined(MACOS)'
+  '';
+
   nativeBuildInputs = [ jam ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [

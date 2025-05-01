From: "Juul-Mc-Goa" <jules.magois.pro@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mixxx: 2.5.0 -> specific commit
Date: Thu, 01 May 2025 12:25:40 +0000
Message-ID: <403296.patch.5b779fab1eff@nixpkgs.nixlore.dev>
In-Reply-To: <403296@nixpkgs.nixlore.dev>
References: <403296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403296/commits/5b779fab1effb31ad2b9c588ff12aa75039234d7
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin mixxx to the commit solving the build issue. Add a cmake flag.
---
 pkgs/applications/audio/mixxx/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index 8c9022df6eca..3c22cdbe3ffe 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -62,8 +62,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "mixxxdj";
     repo = "mixxx";
-    rev = version;
-    hash = "sha256-1ZE2hVwacZve0+IOQs+htK/kl7zFsOWkh/KcrnI6u/M=";
+    rev = "9e3f9bfbac5c6fde7c4ee5fed2b550aa62060a95";
+    hash = "sha256-9z4UqmXR/n1CCr1/YzTNl5SdRgbZgN/i1JNfA4TLaXU=";
   };
 
   nativeBuildInputs = [
@@ -130,6 +130,8 @@ stdenv.mkDerivation rec {
   # see https://github.com/mixxxdj/mixxx/blob/2.3.5/CMakeLists.txt#L1381-L1392
   cmakeFlags = [
     "-DINSTALL_USER_UDEV_RULES=OFF"
+    # "BUILD_TESTING=OFF" must imply "BUILD_BENCH=OFF"
+    "-DBUILD_BENCH=OFF"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

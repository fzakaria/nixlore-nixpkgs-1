From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openal-soft: remove cross-compilation workaround
Date: Mon, 02 Jun 2025 12:29:09 +0000
Message-ID: <413216.patch.3ab768c72997@nixpkgs.nixlore.dev>
In-Reply-To: <413216@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216/commits/3ab768c729979792e21bfb1fbd4f1134c75d51c4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original issue does not re-occur without this option.
---
 pkgs/by-name/op/openalSoft/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openalSoft/package.nix b/pkgs/by-name/op/openalSoft/package.nix
index 44fab06084ac..76430b24fede 100644
--- a/pkgs/by-name/op/openalSoft/package.nix
+++ b/pkgs/by-name/op/openalSoft/package.nix
@@ -42,18 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional pipewireSupport pipewire
     ++ lib.optional pulseSupport libpulseaudio;
 
-  cmakeFlags =
-    [
-      # Automatically links dependencies without having to rely on dlopen, thus
-      # removes the need for NIX_LDFLAGS.
-      (lib.cmakeBool "ALSOFT_DLOPEN" false)
-      # allow oal-soft to find its own data files (e.g. HRTF profiles)
-      (lib.cmakeBool "ALSOFT_SEARCH_INSTALL_DATADIR" true)
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      # https://github.com/NixOS/nixpkgs/issues/183774
-      (lib.cmakeBool "ALSOFT_BACKEND_OSS" false)
-    ];
+  cmakeFlags = [
+    # Automatically links dependencies without having to rely on dlopen, thus
+    # removes the need for NIX_LDFLAGS.
+    (lib.cmakeBool "ALSOFT_DLOPEN" false)
+    # allow oal-soft to find its own data files (e.g. HRTF profiles)
+    (lib.cmakeBool "ALSOFT_SEARCH_INSTALL_DATADIR" true)
+  ];
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

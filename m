From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidcheck: Build shared/static following defaults
Date: Wed, 22 Nov 2023 14:58:15 +0000
Message-ID: <269213.patch.f99aec67dff5@nixpkgs.nixlore.dev>
In-Reply-To: <269213@nixpkgs.nixlore.dev>
References: <269213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269213/commits/f99aec67dff57ac17a955b6b9cfd43f32fb97c39
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake defaults to static which is not what we want. It is
especially dangerous because this library has global variables ---
embedding multiple copies in downstream shared objects used by the same
final executable will cause problems.

`lib.cmakeBool` postdates this release, so inline the definition
somewhat.

(cherry picked from commit b2b9257186c568bae937c09b36067cd6b3448f2a)
(cherry picked from commit f6857aca7f155a9be9ec973d16eab86b802f43e3)
---
 pkgs/development/libraries/rapidcheck/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
index 4d8f34f58c8c..6f3f43799ea4 100644
--- a/pkgs/development/libraries/rapidcheck/default.nix
+++ b/pkgs/development/libraries/rapidcheck/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${lib.toUpper (lib.boolToString (!stdenv.hostPlatform.isStatic))}"
+  ];
+
   # Install the extras headers
   postInstall = ''
     cp -r $src/extras $out

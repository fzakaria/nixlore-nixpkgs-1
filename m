From: "TheWanderingCrow" <contact@wanderingcrow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] patch cmake for 3.25.1
Date: Thu, 13 Mar 2025 21:17:09 +0000
Message-ID: <389652.patch.0e32a0c7e604@nixpkgs.nixlore.dev>
In-Reply-To: <389652@nixpkgs.nixlore.dev>
References: <389652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389652/commits/0e32a0c7e60416d144599eaf542c89a14db40b5e
X-GitHub-Login: TheWanderingCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 3ce4c135e1cf..944f2c67132b 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -104,6 +104,11 @@ in
     WITH_FONTS = "NO";
     WITH_UPDATER = "NO";
 
+    # Patch to CMake 3.25.1 as per https://github.com/NixOS/nixpkgs/issues/445447, this is the current build version upstream https://github.com/Mudlet/Mudlet/commit/933f2551fe3084f0fad6d8b971c6176fe154d8d7#diff-148715d6ea0c0ea0a346af3f6bd610d010d490eca35ac6a9b408748f7ca9e3f4
+    prePatch = ''
+      substituteInPlace CMakeLists.txt --replace-warn "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.25.1)"
+    '';
+
     installPhase =
       ''
         runHook preInstall

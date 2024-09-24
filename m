From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bambootracker,bambootracker-qt6: Fix build on Darwin & Qt6 on Linux
Date: Tue, 24 Sep 2024 13:58:09 +0000
Message-ID: <344221.patch.75db33ffac79@nixpkgs.nixlore.dev>
In-Reply-To: <344221@nixpkgs.nixlore.dev>
References: <344221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344221/commits/75db33ffac79257214079913b2824325640bcb94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bambootracker/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
index f343cd1824b3..419a53006ef1 100644
--- a/pkgs/applications/audio/bambootracker/default.nix
+++ b/pkgs/applications/audio/bambootracker/default.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
   qmakeFlags = [
     "CONFIG+=system_rtaudio"
     "CONFIG+=system_rtmidi"
+  ] ++ lib.optionals (stdenv.cc.isClang || (lib.versionAtLeast qtbase.version "6.0")) [
+    # Clang is extra-strict about some deprecations
+    # Latest Qt6 deprecated QCheckBox::stateChanged(int)
+    "CONFIG+=no_warnings_are_errors"
   ];
 
   postConfigure = "make qmake_all";

From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] bambootracker,bambootracker-qt6: Fix build on Darwin & Qt6 on Linux
Date: Tue, 22 Oct 2024 00:12:07 +0000
Message-ID: <350376.patch.2d83f40591c5@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/2d83f40591c5c8f5e7b76667520bc2ef57cb7bd3
X-GitHub-Login: keatonhasse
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

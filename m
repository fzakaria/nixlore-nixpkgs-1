From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rabbit: fix scikit-learn 1.6.1 compatibility
Date: Thu, 23 Jan 2025 17:05:12 +0000
Message-ID: <376175.patch.ae85ec8140c5@nixpkgs.nixlore.dev>
In-Reply-To: <376175@nixpkgs.nixlore.dev>
References: <376175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376175/commits/ae85ec8140c525b4e6662463605bcd624552e991
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 4db22b625251..95b4fa05fd0b 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -16,6 +17,14 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-QmP6yfVnlYoNVa4EUtKR9xbCnQW2V6deV0+hN9IGtic=";
   };
 
+  patches = [
+    # scikit-learn 1.6.1 support
+    (fetchpatch {
+      url = "https://github.com/natarajan-chidambaram/RABBIT/commit/e1eb159c5beaef013a3e78e5570a0f7b16636ce6.patch";
+      hash = "sha256-dxo7Ex7MIyyK9Agys+V/MLJgUvnbKBiVrhz1T+NRZ1Y=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "numpy"
   ];

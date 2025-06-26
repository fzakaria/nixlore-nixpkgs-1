From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btlejack: remove with lib
Date: Thu, 26 Jun 2025 18:49:32 +0000
Message-ID: <420313.patch.0f5c32760351@nixpkgs.nixlore.dev>
In-Reply-To: <420313@nixpkgs.nixlore.dev>
References: <420313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420313/commits/0f5c327603514cc7d36f7ebd117829df4b437986
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/btlejack/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/btlejack/default.nix b/pkgs/applications/radio/btlejack/default.nix
index 166cd407d0e0..50afe42db0b9 100644
--- a/pkgs/applications/radio/btlejack/default.nix
+++ b/pkgs/applications/radio/btlejack/default.nix
@@ -24,11 +24,11 @@ python3Packages.buildPythonApplication rec {
     python3Packages.halo
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/virtualabs/btlejack";
     description = "Bluetooth Low Energy Swiss-army knife";
     mainProgram = "btlejack";
-    license = licenses.mit;
-    maintainers = with maintainers; [ oxzi ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ oxzi ];
   };
 }

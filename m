From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mark: pin go version to 1.23
Date: Sat, 12 Apr 2025 14:13:51 +0000
Message-ID: <398155.patch.14f8596cff89@nixpkgs.nixlore.dev>
In-Reply-To: <398155@nixpkgs.nixlore.dev>
References: <398155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398155/commits/14f8596cff8901f6005ea542e46fcecabe9baba2
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mark/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mark/package.nix b/pkgs/by-name/ma/mark/package.nix
index ebf3adf13240..d13cb425cf41 100644
--- a/pkgs/by-name/ma/mark/package.nix
+++ b/pkgs/by-name/ma/mark/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo123Module,
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+# Tests with go 1.24 do not work. For now
+# https://github.com/kovetskiy/mark/pull/581#issuecomment-2797872996
+buildGo123Module rec {
   pname = "mark";
   version = "12.1.2";
 

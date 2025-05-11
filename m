From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dotool-udev-rules: set passthru.tests
Date: Sun, 11 May 2025 20:29:13 +0000
Message-ID: <406262.patch.0a6855a244d6@nixpkgs.nixlore.dev>
In-Reply-To: <406262@nixpkgs.nixlore.dev>
References: <406262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406262/commits/0a6855a244d6b69b50c7a11249d81a641192883a
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotool-udev-rules/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dotool-udev-rules/package.nix b/pkgs/by-name/do/dotool-udev-rules/package.nix
index 9af1c4ea531d..fb5d47f09d94 100644
--- a/pkgs/by-name/do/dotool-udev-rules/package.nix
+++ b/pkgs/by-name/do/dotool-udev-rules/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  nixosTests,
   dotool,
 }:
 
@@ -24,6 +25,10 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) dotool;
+  };
+
   meta = dotool.meta // {
     description = "UDev rules for dotool";
   };

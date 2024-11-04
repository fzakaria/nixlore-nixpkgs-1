From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailhog: nixfmt
Date: Mon, 04 Nov 2024 03:09:58 +0000
Message-ID: <353565.patch.05217647b9e6@nixpkgs.nixlore.dev>
In-Reply-To: <353565@nixpkgs.nixlore.dev>
References: <353565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353565/commits/05217647b9e6e7b1a96487f170229ce463aa11f0
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailhog/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mailhog/package.nix b/pkgs/by-name/ma/mailhog/package.nix
index 02912fbb8a7d..d9ef42299be9 100644
--- a/pkgs/by-name/ma/mailhog/package.nix
+++ b/pkgs/by-name/ma/mailhog/package.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
 
 buildGoModule rec {
   pname = "MailHog";
@@ -17,16 +22,24 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  ldflags = [ "-s" "-X main.version=${version}" ];
+  ldflags = [
+    "-s"
+    "-X main.version=${version}"
+  ];
 
-  passthru.tests = { inherit (nixosTests) mailhog; };
+  passthru.tests = {
+    inherit (nixosTests) mailhog;
+  };
 
   meta = with lib; {
     description = "Web and API based SMTP testing";
     mainProgram = "MailHog";
     homepage = "https://github.com/mailhog/MailHog";
     changelog = "https://github.com/mailhog/MailHog/releases/tag/v${version}";
-    maintainers = with maintainers; [ disassembler jojosch ];
+    maintainers = with maintainers; [
+      disassembler
+      jojosch
+    ];
     license = licenses.mit;
   };
 }

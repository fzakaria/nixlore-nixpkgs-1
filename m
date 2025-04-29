From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noti: 3.7.0 -> 3.8.0
Date: Tue, 29 Apr 2025 01:06:58 +0000
Message-ID: <402696.patch.d57be0558465@nixpkgs.nixlore.dev>
In-Reply-To: <402696@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696/commits/d57be05584651498636701873296e4b2e20e351c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/variadico/noti/compare/refs/tags/3.7.0...3.8.0

Changelog: https://github.com/variadico/noti/releases/tag/3.8.0
---
 pkgs/by-name/no/noti/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/no/noti/package.nix b/pkgs/by-name/no/noti/package.nix
index 0c983c9a7450..27b8675652c0 100644
--- a/pkgs/by-name/no/noti/package.nix
+++ b/pkgs/by-name/no/noti/package.nix
@@ -5,25 +5,27 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: rec {
   pname = "noti";
-  version = "3.7.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "variadico";
     repo = "noti";
-    rev = version;
-    hash = "sha256-8CHSbKOiWNYqKBU1kqQm5t02DJq0JfoIaPsU6Ylc46E=";
+    tag = finalAttrs.version;
+    hash = "sha256-FwOS4ifMiODIzKVQufLhkDYOcmXz9dAfWw+hM3rXT/Y=";
   };
 
   vendorHash = null;
 
   nativeBuildInputs = [ installShellFiles ];
 
+  subPackages = [ "cmd/noti" ];
+
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/variadico/noti/internal/command.Version=${version}"
+    "-X github.com/variadico/noti/internal/command.Version=${finalAttrs.version}"
   ];
 
   preCheck = ''
@@ -34,7 +36,7 @@ buildGoModule rec {
     installManPage docs/man/dist/*
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Monitor a process and trigger a notification";
     longDescription = ''
       Monitor a process and trigger a notification.
@@ -43,8 +45,8 @@ buildGoModule rec {
       you when it's done. You can receive messages on your computer or phone.
     '';
     homepage = "https://github.com/variadico/noti";
-    license = licenses.mit;
-    maintainers = with maintainers; [ stites ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stites ];
     mainProgram = "noti";
   };
-}
+})

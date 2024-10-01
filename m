From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] slskd: add version test
Date: Tue, 01 Oct 2024 21:57:15 +0000
Message-ID: <345785.patch.969d59cb119c@nixpkgs.nixlore.dev>
In-Reply-To: <345785@nixpkgs.nixlore.dev>
References: <345785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345785/commits/969d59cb119c335079487640f02969658dd9143f
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4735e4f99648afce30ffc13f7b3f4133a12697c)
---
 pkgs/by-name/sl/slskd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index 804828c5c415..ed60e90b7c63 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -7,6 +7,8 @@
   fetchNpmDeps,
   mono,
   nodejs_18,
+  slskd,
+  testers,
 }:
 
 let
@@ -60,6 +62,10 @@ buildDotnetModule rec {
     mv "$npmRoot"/build $out/lib/slskd/wwwroot
   '';
 
+  passthru = {
+    tests.version = testers.testVersion { package = slskd; };
+  };
+
   meta = {
     description = "Modern client-server application for the Soulseek file sharing network";
     homepage = "https://github.com/slskd/slskd";

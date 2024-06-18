From: "Nick Novitski" <github@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sql-proxy: add passthru.updateScript
Date: Tue, 18 Jun 2024 16:56:55 +0000
Message-ID: <320826.patch.a447ebb01b24@nixpkgs.nixlore.dev>
In-Reply-To: <320826@nixpkgs.nixlore.dev>
References: <320826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320826/commits/a447ebb01b24ae1e7e30f9aeef7e4fabe0d15e68
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/google-cloud-sql-proxy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/google-cloud-sql-proxy/default.nix b/pkgs/tools/misc/google-cloud-sql-proxy/default.nix
index 3bf76cc5bf3c..cfca113bc8df 100644
--- a/pkgs/tools/misc/google-cloud-sql-proxy/default.nix
+++ b/pkgs/tools/misc/google-cloud-sql-proxy/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGo122Module
 , fetchFromGitHub
+, nix-update-script
 }:
 
 buildGo122Module rec {
@@ -22,6 +23,8 @@ buildGo122Module rec {
     "-short"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Utility for ensuring secure connections to Google Cloud SQL instances";
     longDescription = ''

From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] akkoma-frontends.admin-fe: provide update script
Date: Thu, 13 Mar 2025 17:18:43 +0000
Message-ID: <389560.patch.5070591ca7b2@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560/commits/5070591ca7b2a0358c5b090918cec67065a071ae
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0064705ca44ed8f0c98c348c21ad493474b942f8)
---
 pkgs/servers/akkoma/admin-fe/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
index 014ac75f5484..74bbbdd33709 100644
--- a/pkgs/servers/akkoma/admin-fe/default.nix
+++ b/pkgs/servers/akkoma/admin-fe/default.nix
@@ -10,6 +10,7 @@
   python3,
   pkg-config,
   libsass,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -79,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=stable" ];
+  };
+
   meta = {
     description = "Admin interface for Akkoma";
     homepage = "https://akkoma.dev/AkkomaGang/akkoma-fe/";

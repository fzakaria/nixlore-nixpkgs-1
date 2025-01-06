From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] candy-icons: add passthru.updateScript
Date: Mon, 06 Jan 2025 00:37:39 +0000
Message-ID: <371304.patch.db3a3f7c1ba4@nixpkgs.nixlore.dev>
In-Reply-To: <371304@nixpkgs.nixlore.dev>
References: <371304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371304/commits/db3a3f7c1ba4ed53aa1944912d4b609dd3cd24e0
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nix-update-script to passthru.updateScript to keep the icons up to
date
---
 pkgs/by-name/ca/candy-icons/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
index ab9bbd8a9244..e90787803f9c 100644
--- a/pkgs/by-name/ca/candy-icons/package.nix
+++ b/pkgs/by-name/ca/candy-icons/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  unstableGitUpdater,
   gtk3,
 }:
 
@@ -30,6 +31,8 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     homepage = "https://github.com/EliverLara/candy-icons";
     description = "Icon theme colored with sweet gradients";

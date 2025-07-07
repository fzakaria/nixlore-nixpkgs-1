From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kaidan: add updateScript
Date: Mon, 07 Jul 2025 08:04:37 +0000
Message-ID: <423136.patch.20e9bce95fd1@nixpkgs.nixlore.dev>
In-Reply-To: <423136@nixpkgs.nixlore.dev>
References: <423136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423136/commits/20e9bce95fd1161107c51c8335516cd99c129e31
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index 1c4480132643..1a93c50c3e24 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -9,6 +9,7 @@
   zxing-cpp,
   qxmpp,
   gst_all_1,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "User-friendly and modern chat app, using XMPP";
     mainProgram = "kaidan";

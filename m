From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] easyeffects: add updateScript
Date: Wed, 26 Jun 2024 01:16:34 +0000
Message-ID: <322534.patch.ee0d61e58f61@nixpkgs.nixlore.dev>
In-Reply-To: <322534@nixpkgs.nixlore.dev>
References: <322534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322534/commits/ee0d61e58f618f0c934b044e4e586abbab75e9e1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeffects/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index b8103a6ec45b..d82b2404f286 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -27,6 +27,7 @@
   mda_lv2,
   meson,
   ninja,
+  nix-update-script,
   nlohmann_json,
   pipewire,
   pkg-config,
@@ -115,6 +116,10 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Audio effects for PipeWire applications";
     homepage = "https://github.com/wwmm/easyeffects";

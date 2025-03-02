From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] cosmic-settings: add updateScript
Date: Sun, 02 Mar 2025 16:33:38 +0000
Message-ID: <386420.patch.61e11f789f4a@nixpkgs.nixlore.dev>
In-Reply-To: <386420@nixpkgs.nixlore.dev>
References: <386420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386420/commits/61e11f789f4a124c68f518dcbecef1be4954bf28
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-settings/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index 052c35c268b2..6618f69b47ef 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -17,6 +17,7 @@
   expat,
   udev,
   util-linux,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -71,6 +72,15 @@ rustPlatform.buildRustPackage rec {
       --suffix XDG_DATA_DIRS : "$out/share:${cosmic-icons}/share"
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
+
   meta = with lib; {
     homepage = "https://github.com/pop-os/cosmic-settings";
     description = "Settings for the COSMIC Desktop Environment";

From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] Try adding redundant xorg.lib...
Date: Wed, 09 Jul 2025 06:43:02 +0000
Message-ID: <423710.patch.52dcaec0d882@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/52dcaec0d882a597d75afaa7a1c93aee377ff4b5
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 4a636a17e449..8f1ea30e3d86 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -18,6 +18,7 @@
 
   ## Needed for Compiling the native modules
   pkg-config,
+  xorg,
   libsecret,
   libX11,
   libxkbfile,
@@ -85,11 +86,18 @@ buildNpmPackage (finalAttrs: {
     ## Needed for Compiling the native modules
     pkg-config
     libsecret
+
+    xorg.libX11.dev
+    xorg.libxkbfile.dev
+
     libxkbfile.dev
     libX11.dev
   ];
 
   buildInput = [
+    xorg.libX11.dev
+    xorg.libxkbfile.dev
+
     libX11.dev
     libxkbfile.dev
   ];

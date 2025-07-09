From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] feat: Add nativeBuildInputs
Date: Wed, 09 Jul 2025 06:42:59 +0000
Message-ID: <423710.patch.2309aee05f53@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/2309aee05f53434889e4b367017f77192bc0465b
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 523197246ee0..ee3ed1669381 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -50,6 +50,21 @@ buildNpmPackage (finalAttrs: {
 
   npmBuildScript = "build:electron";
 
+  nativeBuildInputs = [
+    ## Needed for Executing package.json scripts
+    # nodejs
+    # (python3.withPackages (ps: [ ps.distutils ]))
+
+    # finalAttrs.node-gyp
+    node-gyp
+
+    ## Needed for Compiling the native modules
+    pkg-config
+    libsecret
+    libxkbfile
+    libX11
+  ];
+
   # [Long] Description summarised manually from following 3 pages:
   # https://eclipsesource.com/blogs/2018/06/20/welcome-at-eclipse-theia/
   # https://eclipsesource.com/blogs/2024/07/12/vs-code-vs-theia-ide/

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: disable auto-updates
Date: Tue, 20 Aug 2024 14:41:45 +0000
Message-ID: <336078.patch.8fb69d99c0d3@nixpkgs.nixlore.dev>
In-Reply-To: <336078@nixpkgs.nixlore.dev>
References: <336078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336078/commits/8fb69d99c0d34f479096613440895367a05cc8eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 91f14aafafcf..4019236fa14f 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -125,6 +125,9 @@ rustPlatform.buildRustPackage rec {
         "${src}/assets/fonts/zed-sans"
       ];
     };
+    # Setting this environment variable allows to disable auto-updates
+    # https://zed.dev/docs/development/linux#notes-for-packaging-zed
+    ZED_UPDATE_EXPLANATION = "zed has been installed using nix. Auto-updates have thus been disabled.";
   };
 
   RUSTFLAGS = if withGLES then "--cfg gles" else "";

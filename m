From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad_realthunder: init at 2023.01.31
Date: Mon, 04 Dec 2023 19:15:22 +0000
Message-ID: <272110.patch.519d6a885b07@nixpkgs.nixlore.dev>
In-Reply-To: <272110@nixpkgs.nixlore.dev>
References: <272110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272110/commits/519d6a885b07187fc4f1c62c1f82a3084478dbbf
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aecbd7eeb1ec..123737dc3824 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32166,6 +32166,16 @@ with pkgs;
       shiboken2;
   };
 
+  freecad_realthunder = freecad.overrideAttrs (finalAttrs: {
+    version = "2023.01.31";
+    src = fetchFromGitHub {
+      owner = "realthunder";
+      repo = "FreeCAD";
+      rev = "${finalAttrs.version}-edge";
+      hash = "sha256-gUziaW0HdhbNvl6rZz7n18e5f7RTHUyV8FRTkd2uzdE=";
+    };
+  });
+
   freedv = callPackage ../applications/radio/freedv {
     inherit (darwin.apple_sdk.frameworks) AppKit AVFoundation Cocoa CoreMedia;
     codec2 = codec2.override {

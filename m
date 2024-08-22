From: "Alexander Lash" <167740+abl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] only apply m1 patch when on darwin-aarch64
Date: Thu, 22 Aug 2024 22:25:22 +0000
Message-ID: <336636.patch.b8f97223b12e@nixpkgs.nixlore.dev>
In-Reply-To: <336636@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636/commits/b8f97223b12e8f8eebadc4cd5921c1c3f415759a
X-GitHub-Login: abl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index 75084aed4ec4..a2a9f1941b84 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -18,7 +18,8 @@ buildGoModule rec {
 
   # https://github.com/CtrlSpice/otel-desktop-viewer/issues/139
   # https://github.com/NixOS/nixpkgs/issues/301925
-  patches = [ ./version-0.1.4.patch ./go-m1cpu-0.1.6.patch ];
+  patches = [ ./version-0.1.4.patch ]
+    ++ lib.optional (stdenv.system == "aarch64-darwin") "./go-m1cpu-0.1.6.patch";
 
   subPackages = [ "..." ];
 

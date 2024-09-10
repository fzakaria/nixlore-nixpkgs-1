From: "Kevin Rangel" <code@venikx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] excalidraw_export: flag broken on darwin
Date: Tue, 10 Sep 2024 19:30:28 +0000
Message-ID: <341078.patch.37ffee83aeea@nixpkgs.nixlore.dev>
In-Reply-To: <341078@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078/commits/37ffee83aeead19da0372ed721aba9b6dd1a4524
X-GitHub-Login: venikx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/excalidraw_export/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
index 13e5d5b53884..e265af7ed94b 100644
--- a/pkgs/by-name/ex/excalidraw_export/package.nix
+++ b/pkgs/by-name/ex/excalidraw_export/package.nix
@@ -5,6 +5,7 @@
   cairo,
   pango,
   pkg-config,
+  stdenv,
 }:
 
 buildNpmPackage rec {
@@ -34,5 +35,6 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ venikx ];
     mainProgram = "excalidraw_export";
+    broken = stdenv.isDarwin;
   };
 }

From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: remove unused systemd dependency
Date: Fri, 09 May 2025 13:22:11 +0000
Message-ID: <405572.patch.7bb38d03cc46@nixpkgs.nixlore.dev>
In-Reply-To: <405572@nixpkgs.nixlore.dev>
References: <405572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405572/commits/7bb38d03cc46755db919c4608ea419df3a3e061c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cage/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index d11cb43ba4fd..da65e11ca75e 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -14,7 +14,6 @@
   pixman,
   libxkbcommon,
   xcbutilwm,
-  systemd,
   libGL,
   libX11,
   xwayland ? null,
@@ -52,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     libxkbcommon
     xcbutilwm
-    systemd
     libGL
     libX11
   ];
@@ -69,7 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.hjdskes.nl/projects/cage/";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [
+      primeos
+      ehmry
+    ];
     mainProgram = "cage";
   };
 })

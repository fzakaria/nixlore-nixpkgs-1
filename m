From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] babeltrace: add update script
Date: Fri, 10 May 2024 15:23:44 +0000
Message-ID: <310617.patch.b0a25eca2858@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617/commits/b0a25eca28580c6751bc65f94f6f465b1386f468
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babeltrace/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ba/babeltrace/package.nix b/pkgs/by-name/ba/babeltrace/package.nix
index 42f12ed5cf71..6501d9328537 100644
--- a/pkgs/by-name/ba/babeltrace/package.nix
+++ b/pkgs/by-name/ba/babeltrace/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gitUpdater,
   autoreconfHook,
   pkg-config,
   glib,
@@ -42,6 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature (stdenv.hostPlatform == stdenv.buildPlatform) "debug-info")
   ];
 
+  passthru.updateScript = gitUpdater {
+    url = "https://git.efficios.com/babeltrace.git";
+    rev-prefix = "v";
+    # Versions 2.x are packaged independently as babeltrace2
+    ignoredVersions = "^[^1]";
+  };
+
   meta = {
     description = "Command-line tool and library to read and convert LTTng tracefiles";
     homepage = "https://www.efficios.com/babeltrace";

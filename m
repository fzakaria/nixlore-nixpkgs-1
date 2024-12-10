From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: backport auth lockscreen fixes
Date: Tue, 10 Dec 2024 17:04:42 +0000
Message-ID: <363985.patch.2058ab6ffa05@nixpkgs.nixlore.dev>
In-Reply-To: <363985@nixpkgs.nixlore.dev>
References: <363985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363985/commits/2058ab6ffa055492326e21ee16f60c6b88927fd9
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index f0c21d7aad87..f5caaa88b3fb 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -2,6 +2,7 @@
   lib,
   flutter324,
   fetchFromGitHub,
+  fetchpatch,
   webkitgtk_4_0,
   sqlite,
   libayatana-appindicator,
@@ -30,6 +31,18 @@ flutter324.buildFlutterApplication rec {
 
   sourceRoot = "${src.name}/auth";
 
+  patches = [
+    # Fixes an issue that would allow device credential based app lock to be short-circuited.
+    # Included in 4.1.0, which introduces breaking changes to the app name and storage path,
+    # so instead of updating to 4.1.0 on 24.11 we backport the patch instead.
+    # https://github.com/ente-io/ente/pull/3545
+    (fetchpatch {
+      url = "https://github.com/ente-io/ente/commit/c56a96454a9971d418ed30bfccc7302f301d7a2c.patch";
+      stripLen = 1;
+      hash = "sha256-LcwzC5/COHurQE+OqN9HoAXezxsR9jQyQbsdJXrTs6c=";
+    })
+  ];
+
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
   patchPhase = ''

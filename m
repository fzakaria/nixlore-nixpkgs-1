From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.osxphotos: add missing tzdata dependency, mark broken due to in tree missing utitools
Date: Sun, 06 Jul 2025 17:54:49 +0000
Message-ID: <422984.patch.d276fd09d895@nixpkgs.nixlore.dev>
In-Reply-To: <422984@nixpkgs.nixlore.dev>
References: <422984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422984/commits/d276fd09d8959486cb3c2bd2b23d28f13c1c63b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osxphotos/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index eece6a6c86b3..05c4962bf059 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -25,6 +25,7 @@
   tenacity,
   textx,
   toml,
+  tzdata,
   wrapt,
   wurlitzer,
   xdg-base-dirs,
@@ -67,6 +68,7 @@ buildPythonPackage rec {
     tenacity
     textx
     toml
+    tzdata
     wrapt
     wurlitzer
     xdg-base-dirs
@@ -108,6 +110,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/RhetTbull/osxphotos/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
-    broken = stdenv.hostPlatform.isDarwin;
+    # missing utitools dependency
+    broken = true && stdenv.hostPlatform.isDarwin;
   };
 }

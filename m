From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: add patch to fix udevadm verify issues
Date: Mon, 05 May 2025 14:35:58 +0000
Message-ID: <404385.patch.31b65676c346@nixpkgs.nixlore.dev>
In-Reply-To: <404385@nixpkgs.nixlore.dev>
References: <404385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404385/commits/31b65676c346681e09b3db4a8a8a7a552ccf384a
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upower/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upower/package.nix b/pkgs/by-name/up/upower/package.nix
index 529d2e43ee93..b0c0c09573d3 100644
--- a/pkgs/by-name/up/upower/package.nix
+++ b/pkgs/by-name/up/upower/package.nix
@@ -71,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://gitlab.freedesktop.org/upower/upower/-/commit/9ee76826bd41a5d3a377dfd6f5835f42ec50be9a.patch";
         hash = "sha256-E56iz/iHn+VM7Opo0a13A5nhnB9nf6C7Y1kyWzk4ZnU=";
       })
+      # Fix style issues in the udev rules file
+      (fetchpatch {
+        url = "https://gitlab.freedesktop.org/upower/upower/-/commit/6f9d84694da56b317989b8c34250b60d833a4b29.patch";
+        hash = "sha256-xBUbf4qz9Llmw7CuKKMp/uPk7JqwjB4+p7z9kMOVRuE=";
+      })
     ];
 
   strictDeps = true;
@@ -163,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs src/linux/unittest_inspector.py
 
     substituteInPlace src/linux/integration-test.py \
-      --replace "/usr/share/dbus-1" "$out/share/dbus-1"
+      --replace-fail "/usr/share/dbus-1" "$out/share/dbus-1"
   '';
 
   preCheck = ''

From: "Frothy" <76622149+FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-utils: fix build on darwin
Date: Sun, 11 Feb 2024 17:03:21 +0000
Message-ID: <288082.patch.0f2221d0e4d1@nixpkgs.nixlore.dev>
In-Reply-To: <288082@nixpkgs.nixlore.dev>
References: <288082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288082/commits/0f2221d0e4d1f643b31623788d2b9f99911abcc1
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 3db16f067148..b74c678eb4e0 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -36,14 +36,16 @@ let
     {
       scripts = [ "bin/xdg-desktop-icon" ];
       interpreter = "${bash}/bin/bash";
-      inputs = commonDeps ++ [ xdg-user-dirs ];
-      execer = [
+      inputs = commonDeps ++ lib.optionals (!stdenv.isDarwin) [ xdg-user-dirs ];
+      execer = lib.optionals (!stdenv.isDarwin) [
         "cannot:${xdg-user-dirs}/bin/xdg-user-dir"
       ];
       # These are desktop-specific, so we don't want xdg-utils to be able to
       # call them when in a different setup.
       fake.external = commonFakes ++ [
         "gconftool-2"   # GNOME2
+      ] ++ lib.optionals stdenv.isDarwin [
+        "xdg-user-dir"
       ];
       keep."$KDE_SESSION_VERSION" = true;
       prologue = commonPrologue;

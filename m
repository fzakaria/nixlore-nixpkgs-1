From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wemeet-wayland-screenshare: 0-unstable-2025-01-06 -> 0-unstable-2025-05-31
Date: Thu, 05 Jun 2025 07:53:38 +0000
Message-ID: <414162.patch.ac424fab9ade@nixpkgs.nixlore.dev>
In-Reply-To: <414162@nixpkgs.nixlore.dev>
References: <414162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414162/commits/ac424fab9ade691101bae0bb9e075ce7c5450e17
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wemeet/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 0cde796af895..2afddc259ab2 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -45,13 +45,13 @@
 let
   wemeet-wayland-screenshare = stdenv.mkDerivation {
     pname = "wemeet-wayland-screenshare";
-    version = "0-unstable-2025-01-06";
+    version = "0-unstable-2025-05-31";
 
     src = fetchFromGitHub {
       owner = "xuwd1";
       repo = "wemeet-wayland-screenshare";
-      rev = "ab226c63380c4233e2f490ba17e6ea8f393999e2";
-      hash = "sha256-nBkbyy0VGOaPNVsEA02bSlTI6eQoVr/QVpEEpCuFdUw=";
+      rev = "7f338966e162612b09d838512b11af5901414d05";
+      hash = "sha256-UtPcgEa+9KrF4CblC8D4oClvVJs+a5DWtwH/fD7puVs=";
       fetchSubmodules = true;
     };
 
@@ -83,8 +83,8 @@ let
     };
   };
 
+  # for mitigating file transfer crashes
   libwemeetwrap = stdenv.mkDerivation {
-    # for mitigating file transfer crashes
     pname = "libwemeetwrap";
     version = "0-unstable-2023-12-14";
 
@@ -96,9 +96,7 @@ let
 
     dontWrapQtApps = true;
 
-    nativeBuildInputs = [
-      pkg-config
-    ];
+    nativeBuildInputs = [ pkg-config ];
 
     buildInputs = [
       openssl

From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] wip
Date: Fri, 23 Feb 2024 08:34:43 +0000
Message-ID: <290808.patch.ee675b1af234@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/ee675b1af234771aa1d412a291cacd39b6b236cf
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/mk-corretto.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 46e808aa02ab..748ed135f8c0 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -73,8 +73,9 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
           ":installers:mac:tar:packaging"
         else ":installers:linux:universal:tar:packageBuildResults";
       extraConfig = builtins.concatStringsSep " " [
+        "--with-sysroot=${darwin.apple_sdk.frameworks.Foundation}"
         # Fix "configure: error: Invalid SDK or SYSROOT path, dependent framework headers not found"
-        "--with-xcode-path=$(xcode-select -p)"
+        "--with-xcode-path=${xcbuild}/Applications/Xcode.app"
         # Fix error: 'new' file not found
         "--disable-precompiled-headers"
         # Fix missing cups

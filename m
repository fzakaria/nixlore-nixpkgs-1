From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foot: fix command paths
Date: Mon, 01 Jul 2024 00:51:27 +0000
Message-ID: <323685.patch.faf16dfa09a9@nixpkgs.nixlore.dev>
In-Reply-To: <323685@nixpkgs.nixlore.dev>
References: <323685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323685/commits/faf16dfa09a9c3d922adcb78a567d52eae6cb013
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/foot/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
index 0af07518001a..51172998fb9c 100644
--- a/pkgs/applications/terminal-emulators/foot/default.nix
+++ b/pkgs/applications/terminal-emulators/foot/default.nix
@@ -23,6 +23,8 @@
 # for clang stdenv check
 , foot
 , llvmPackages
+, libnotify
+, xdg-utils
 }:
 
 let
@@ -101,6 +103,12 @@ stdenv.mkDerivation {
     hash = "sha256-p+qaWHBrUn6YpNyAmQf6XoQyO3degHP5oMN53/9gIr4=";
   };
 
+  postPatch = ''
+    substituteInPlace config.c \
+      --replace-fail notify-send "${lib.getExe' libnotify "notify-send"}" \
+      --replace-fail xdg-open "${lib.getExe' xdg-utils "xdg-open"}"
+  '';
+
   separateDebugInfo = true;
 
   depsBuildBuild = [

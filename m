From: "Marin Kitagawa" <49131888+Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Notesnook v3.0.8 -> v3.0.13
Date: Sat, 27 Jul 2024 17:10:38 +0000
Message-ID: <330464.patch.0b36a25408fa@nixpkgs.nixlore.dev>
In-Reply-To: <330464@nixpkgs.nixlore.dev>
References: <330464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330464/commits/0b36a25408fadbd2bf3a78e045606bb87929c586
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/notesnook/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
index ebac30c58a6c..0843533dcb3e 100644
--- a/pkgs/applications/misc/notesnook/default.nix
+++ b/pkgs/applications/misc/notesnook/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "notesnook";
-  version = "3.0.8";
+  version = "3.0.13";
 
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
@@ -11,14 +11,16 @@ let
     x86_64-linux = "linux_x86_64.AppImage";
     x86_64-darwin = "mac_x64.dmg";
     aarch64-darwin = "mac_arm64.dmg";
+    aarch64-linux = "linux_arm64.AppImage";
   }.${system} or throwSystem;
 
   src = fetchurl {
     url = "https://github.com/streetwriters/notesnook/releases/download/v${version}/notesnook_${suffix}";
     hash = {
-      x86_64-linux = "sha256-H25PGhCD5uqh2BHMMjb7GyftinBsRs2O5+9xNNV+5m4=";
-      x86_64-darwin = "sha256-uT4xo4LT70jq7bHmiYu4FL8Fldppc2ai8yEZzGMzM6Q=";
-      aarch64-darwin = "sha256-D5KIXHhzXXBOEcoOn2QKKUbVGMWhRW+L7fgxRxLpX/0=";
+      x86_64-linux = "sha256-g88iwaa/8I4ZINT7SpSOpI11ZbD9iQIH/XwlsCz2fSk=";
+      x86_64-darwin = "sha256-ltmuo7kKLJ3SjYqaFoHDwY+LapPiLgwQ5GjLWwX/k+c=";
+      aarch64-darwin = "sha256-lC585vGGCCwdHBPRxJ/rVJWo22Khx285Q0zyhSIGkUM=";
+      aarch64-linux = "sha256-fFDvVB/lFBTZWtrnROmgDXBYD9D/86NHHvJPp8cIoYE=";
     }.${system} or throwSystem;
   };
 

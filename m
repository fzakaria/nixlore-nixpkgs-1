From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud31Packages.apps.recognize: throw a proper error message when the nextcloud version is not supported
Date: Fri, 07 Mar 2025 16:57:36 +0000
Message-ID: <387961.patch.52eb593cf31f@nixpkgs.nixlore.dev>
In-Reply-To: <387961@nixpkgs.nixlore.dev>
References: <387961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387961/commits/52eb593cf31fda197e09e67f8638dcf7d29be796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index ee8133ed105a..bd893365509d 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -27,7 +27,9 @@ let
       modelHash = "sha256-M/j5wVOBLR7xMVJQWDUWAzLajRUBYEzHSNBsRSBUgfM=";
     };
   };
-  currentVersionInfo = latestVersionForNc.${ncVersion};
+  currentVersionInfo =
+    latestVersionForNc.${ncVersion}
+      or (throw "recognize currently does not support nextcloud version ${ncVersion}");
 in
 stdenv.mkDerivation rec {
   pname = "nextcloud-app-recognize";

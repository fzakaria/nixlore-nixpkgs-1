From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] defold: remove unnecessary platform checks
Date: Mon, 17 Mar 2025 22:55:54 +0000
Message-ID: <390803.patch.d80ecabc184c@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/d80ecabc184c568eec163756b2ed56ad40760165
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index 4034e68b770b..d09e66959c98 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -3,20 +3,15 @@
   lib,
   libarchive,
   makeDesktopItem,
-  stdenv,
   buildFHSEnv,
 }:
 let
   version = "1.9.8";
 
-  defold =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchzip {
-        url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.zip";
-        hash = "sha256-Pn7jNw8oFZfgn5vHuJ3H9n+6YQ9cTev9ntDFrCiJI9s=";
-      }
-    else
-      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  defold = fetchzip {
+    url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.zip";
+    hash = "sha256-Pn7jNw8oFZfgn5vHuJ3H9n+6YQ9cTev9ntDFrCiJI9s=";
+  };
 
   # https://github.com/defold/defold/blob/67542769598a1b794877c96f740f3f527f63f491/editor/src/clj/editor/app_view.clj#L2748
   desktopItem = makeDesktopItem {

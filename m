From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: fix cross compilation by replacing hardcoded pkg-config with $PKG_CONFIG
Date: Tue, 28 Nov 2023 01:40:35 +0000
Message-ID: <270539.patch.b9969d49acfc@nixpkgs.nixlore.dev>
In-Reply-To: <270539@nixpkgs.nixlore.dev>
References: <270539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270539/commits/b9969d49acfcd78b6708fe9155432037d5c9f696
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 183b49b909d8..21a944301739 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -511,7 +511,7 @@ buildStdenv.mkDerivation {
     cd mozobj
   '' + lib.optionalString (lib.versionAtLeast version "120") ''
     # https://bugzilla.mozilla.org/show_bug.cgi?id=1864083
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config dbus-1 --cflags)"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $($PKG_CONFIG dbus-1 --cflags)"
   '';
 
   postBuild = ''

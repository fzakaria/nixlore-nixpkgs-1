From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] telegram-bot-api: move to pkgs/by-name
Date: Tue, 29 Oct 2024 12:38:26 +0000
Message-ID: <352099.patch.2e7419936818@nixpkgs.nixlore.dev>
In-Reply-To: <352099@nixpkgs.nixlore.dev>
References: <352099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352099/commits/2e74199368188f308c134c0a9e1da89ee521d488
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-bot-api/package.nix | 26 ++++++++++++++++++++
 pkgs/servers/telegram-bot-api/default.nix    | 26 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/te/telegram-bot-api/package.nix
 delete mode 100644 pkgs/servers/telegram-bot-api/default.nix

diff --git a/pkgs/by-name/te/telegram-bot-api/package.nix b/pkgs/by-name/te/telegram-bot-api/package.nix
new file mode 100644
index 000000000000..dce7eea0ccd6
--- /dev/null
+++ b/pkgs/by-name/te/telegram-bot-api/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, cmake, gperf, openssl, zlib }:
+
+stdenv.mkDerivation {
+  pname = "telegram-bot-api";
+  version = "7.10";
+
+  src = fetchFromGitHub {
+    repo = "telegram-bot-api";
+    owner = "tdlib";
+    rev = "a186a9ae823d91678ace87ef5b920688c555f5b5";
+    hash = "sha256-1oGDR9WLWC/0QyAmTkMWkbkD+49/gU/nWBZq0mMOl8g=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake gperf ];
+  buildInputs = [ openssl zlib ];
+
+  meta = with lib; {
+    description = "Telegram Bot API server";
+    homepage = "https://github.com/tdlib/telegram-bot-api";
+    license = licenses.boost;
+    maintainers = with maintainers; [ Anillc Forden ];
+    platforms = platforms.all;
+    mainProgram = "telegram-bot-api";
+  };
+}
diff --git a/pkgs/servers/telegram-bot-api/default.nix b/pkgs/servers/telegram-bot-api/default.nix
deleted file mode 100644
index dce7eea0ccd6..000000000000
--- a/pkgs/servers/telegram-bot-api/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, gperf, openssl, zlib }:
-
-stdenv.mkDerivation {
-  pname = "telegram-bot-api";
-  version = "7.10";
-
-  src = fetchFromGitHub {
-    repo = "telegram-bot-api";
-    owner = "tdlib";
-    rev = "a186a9ae823d91678ace87ef5b920688c555f5b5";
-    hash = "sha256-1oGDR9WLWC/0QyAmTkMWkbkD+49/gU/nWBZq0mMOl8g=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake gperf ];
-  buildInputs = [ openssl zlib ];
-
-  meta = with lib; {
-    description = "Telegram Bot API server";
-    homepage = "https://github.com/tdlib/telegram-bot-api";
-    license = licenses.boost;
-    maintainers = with maintainers; [ Anillc Forden ];
-    platforms = platforms.all;
-    mainProgram = "telegram-bot-api";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78432a806ea6..e13f4de011a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32592,8 +32592,6 @@ with pkgs;
       else stdenv;
   };
 
-  telegram-bot-api = callPackage ../servers/telegram-bot-api { };
-
   tektoncd-cli = callPackage ../applications/networking/cluster/tektoncd-cli { };
 
   tg = python3Packages.callPackage ../applications/networking/instant-messengers/telegram/tg { };

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sioclient: migrate to by-name
Date: Thu, 04 Jan 2024 20:07:23 +0000
Message-ID: <278763.patch.e327ffa53a03@nixpkgs.nixlore.dev>
In-Reply-To: <278763@nixpkgs.nixlore.dev>
References: <278763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278763/commits/e327ffa53a031fa0f454371922e17e87f0134bbe
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioclient/package.nix         | 38 +++++++++++++++++++
 .../libraries/sioclient/default.nix           | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/si/sioclient/package.nix
 delete mode 100644 pkgs/development/libraries/sioclient/default.nix

diff --git a/pkgs/by-name/si/sioclient/package.nix b/pkgs/by-name/si/sioclient/package.nix
new file mode 100644
index 000000000000..55fc1495b2f3
--- /dev/null
+++ b/pkgs/by-name/si/sioclient/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, asio
+, rapidjson
+, websocketpp
+}:
+
+stdenv.mkDerivation {
+  pname = "sioclient";
+  version = "3.1.0-unstable-2023-11-10";
+
+  src = fetchFromGitHub {
+    owner = "socketio";
+    repo = "socket.io-client-cpp";
+    rev = "0dc2f7afea17a0e5bfb5e9b1e6d6f26ab1455cef";
+    hash = "sha256-iUKWDv/CS2e68cCSM0QUobkfz2A8ZjJ7S0zw7rowQJ0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    asio
+    rapidjson
+    websocketpp
+  ];
+
+  meta = with lib; {
+    description = "C++11 implementation of Socket.IO client";
+    homepage = "https://github.com/socketio/socket.io-client-cpp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/sioclient/default.nix b/pkgs/development/libraries/sioclient/default.nix
deleted file mode 100644
index 55fc1495b2f3..000000000000
--- a/pkgs/development/libraries/sioclient/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, asio
-, rapidjson
-, websocketpp
-}:
-
-stdenv.mkDerivation {
-  pname = "sioclient";
-  version = "3.1.0-unstable-2023-11-10";
-
-  src = fetchFromGitHub {
-    owner = "socketio";
-    repo = "socket.io-client-cpp";
-    rev = "0dc2f7afea17a0e5bfb5e9b1e6d6f26ab1455cef";
-    hash = "sha256-iUKWDv/CS2e68cCSM0QUobkfz2A8ZjJ7S0zw7rowQJ0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    asio
-    rapidjson
-    websocketpp
-  ];
-
-  meta = with lib; {
-    description = "C++11 implementation of Socket.IO client";
-    homepage = "https://github.com/socketio/socket.io-client-cpp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 939ef3b0819e..3ab63a6054bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24994,8 +24994,6 @@ with pkgs;
 
   simpleitk = callPackage ../development/libraries/simpleitk { lua = lua5_4; };
 
-  sioclient = callPackage ../development/libraries/sioclient { };
-
   sfml = callPackage ../development/libraries/sfml {
     inherit (darwin.apple_sdk.frameworks) IOKit Foundation AppKit OpenAL;
   };

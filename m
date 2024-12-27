From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libskk: fix build
Date: Fri, 27 Dec 2024 13:33:46 +0000
Message-ID: <368546.patch.29096d45f609@nixpkgs.nixlore.dev>
In-Reply-To: <368546@nixpkgs.nixlore.dev>
References: <368546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368546/commits/29096d45f60972dc1df0380463427a4d5e8050d6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libskk/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libskk/package.nix b/pkgs/by-name/li/libskk/package.nix
index 6bb44ce70d63..6ef8dcbe86f3 100644
--- a/pkgs/by-name/li/libskk/package.nix
+++ b/pkgs/by-name/li/libskk/package.nix
@@ -22,8 +22,14 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ueno";
     repo = "libskk";
-    rev = version;
-    sha256 = "0y279pcgs3jrsi9vzx086xhz9jbz23dqqijp4agygc9ackp9sxy5";
+    tag = version;
+    hash = "sha256-xXed7mQqseefIldGjNsQf8n0YTcI9L9T1FkO/dhNR3g=";
+  };
+
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=int-conversion"
+    ];
   };
 
   patches = [

From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] Avoid top-level `with ...;` in pkgs/tools/misc/kargo/default.nix
Date: Tue, 26 Mar 2024 19:01:22 +0000
Message-ID: <299278.patch.3b5e5a5d5655@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/3b5e5a5d5655a5b1d1c4c72ac8128324270718f7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kargo/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/kargo/default.nix b/pkgs/tools/misc/kargo/default.nix
index 2097d47aa1ba..ba6e91e55bbf 100644
--- a/pkgs/tools/misc/kargo/default.nix
+++ b/pkgs/tools/misc/kargo/default.nix
@@ -1,6 +1,20 @@
 { lib, fetchurl, python3Packages }:
 
-with python3Packages;
+let
+  inherit (python3Packages)
+    ansible-core
+    boto
+    buildPythonApplication
+    cffi
+    cryptography
+    libcloud
+    markupsafe
+    netaddr
+    pyasn1
+    requests
+    setuptools
+    ;
+in
 
 buildPythonApplication rec {
   version = "0.4.8";

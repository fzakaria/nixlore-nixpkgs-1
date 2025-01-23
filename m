From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stubby: fix build on non-Linux
Date: Thu, 23 Jan 2025 13:07:58 +0000
Message-ID: <376120.patch.d2f78782adcc@nixpkgs.nixlore.dev>
In-Reply-To: <376120@nixpkgs.nixlore.dev>
References: <376120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376120/commits/d2f78782adcc0eca968ed73eb50f382ba23c1b6a
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd` is Linux only, so only use it then. Fixes e.g. Darwin build.
---
 pkgs/development/libraries/getdns/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
index 3be26afe3e52..dda34ffa5a27 100644
--- a/pkgs/development/libraries/getdns/default.nix
+++ b/pkgs/development/libraries/getdns/default.nix
@@ -97,12 +97,14 @@ rec {
       yq
     ];
 
-    buildInputs = [
-      getdns
-      libyaml
-      openssl
-      systemd
-    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.Security ];
+    buildInputs =
+      [
+        getdns
+        libyaml
+        openssl
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.Security ];
 
     postInstall = ''
       rm -r $out/share/doc

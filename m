From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ntfy: drop optional brackets
Date: Sat, 25 Jan 2025 18:01:49 +0000
Message-ID: <376764.patch.629e9feaae4d@nixpkgs.nixlore.dev>
In-Reply-To: <376764@nixpkgs.nixlore.dev>
References: <376764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376764/commits/629e9feaae4d584ca7a1cab2047c2e9e60b12d3c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy/default.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/ntfy/default.nix b/pkgs/tools/misc/ntfy/default.nix
index a37df5d36377..3a79df2eae56 100644
--- a/pkgs/tools/misc/ntfy/default.nix
+++ b/pkgs/tools/misc/ntfy/default.nix
@@ -85,25 +85,25 @@ python.pkgs.buildPythonApplication rec {
         appdirs
         ntfy-webpush
       ]
-      ++ (lib.optionals withXmpp [
+      ++ lib.optionals withXmpp [
         sleekxmpp
         dnspython
-      ])
-      ++ (lib.optionals withMatrix [
+      ]
+      ++ lib.optionals withMatrix [
         matrix-client
-      ])
-      ++ (lib.optionals withSlack [
+      ]
+      ++ lib.optionals withSlack [
         slack-sdk
-      ])
-      ++ (lib.optionals withEmoji [
+      ]
+      ++ lib.optionals withEmoji [
         emoji
-      ])
-      ++ (lib.optionals withPid [
+      ]
+      ++ lib.optionals withPid [
         psutil
-      ])
-      ++ (lib.optionals withDbus [
+      ]
+      ++ lib.optionals withDbus [
         dbus-python
-      ])
+      ]
     );
 
   nativeCheckInputs = with python.pkgs; [

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/96] home-assistant: pin aiomqtt to version 2.0.1
Date: Wed, 05 Feb 2025 19:51:57 +0000
Message-ID: <379685.patch.2d19721693d5@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/2d19721693d54b0fecd6566a1e4aea97cd21f89a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 2b4f587dc2e4..d3f0436672bc 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -45,6 +45,17 @@ let
         ];
       });
 
+      aiomqtt = super.aiomqtt.overridePythonAttrs (rec {
+        version = "2.0.1";
+        src = fetchFromGitHub {
+          owner = "sbtinstruments";
+          repo = "aiomqtt";
+          tag = "v${version}";
+          hash = "sha256-bV1elEO1518LVLwNDN5pzjxRgcG34K1XUsK7fTw8h+8=";
+        };
+        meta.broken = false;
+      });
+
       aioskybell = super.aioskybell.overridePythonAttrs (oldAttrs: rec {
         version = "22.7.0";
         src = fetchFromGitHub {

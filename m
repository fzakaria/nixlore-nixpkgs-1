From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/96] home-assistant: pin pyrail to version 0.0.3
Date: Wed, 05 Feb 2025 19:51:50 +0000
Message-ID: <379685.patch.378c44a989f0@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/378c44a989f06d3d850ea53f8cb32d217430d6b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 40d1389c20ad..a0bed6e90653 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -235,6 +235,18 @@ let
         };
       });
 
+      pyrail = super.pyrail.overridePythonAttrs (rec {
+        version = "0.0.3";
+        src = fetchPypi {
+          pname = "pyrail";
+          inherit version;
+          hash = "sha256-XxcVcRXMjYAKevANAqNJkGDUWfxDaLqgCL6XL9Lhsf4=";
+        };
+        env.CI_JOB_ID = version;
+        build-system = [ self.setuptools ];
+        dependencies = [ self.requests ];
+      });
+
       # snmp component does not support pysnmp 7.0+
       pysnmp = super.pysnmp.overridePythonAttrs (oldAttrs: rec {
         version = "6.2.6";

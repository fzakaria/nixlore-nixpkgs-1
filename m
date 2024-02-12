From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: pin paho-mqtt at 1.6.1
Date: Mon, 12 Feb 2024 06:21:59 +0000
Message-ID: <288219.patch.a529b3a14008@nixpkgs.nixlore.dev>
In-Reply-To: <288219@nixpkgs.nixlore.dev>
References: <288219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288219/commits/a529b3a140082e3456630295a4f8510739460056
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index cc42a6b90582..af4be2aa940a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -304,6 +304,29 @@ let
         };
       });
 
+      # pinned due to API changes in 2.0.0
+      paho-mqtt = super.paho-mqtt.overridePythonAttrs (old: rec {
+        version = "1.6.1";
+
+        src = fetchFromGitHub {
+          owner = "eclipse";
+          repo = "paho.mqtt.python";
+          rev = "v${version}";
+          hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
+        };
+
+        build-system = with self; [
+          setuptools
+        ];
+
+        nativeCheckInputs = with self; [
+          pytestCheckHook
+          six
+        ];
+
+        preCheck = "";
+      });
+
       # Pinned due to API changes in 0.1.0
       poolsense = super.poolsense.overridePythonAttrs (oldAttrs: rec {
         version = "0.0.8";

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: pin ollama at 0.3.3
Date: Wed, 01 Jan 2025 16:56:48 +0000
Message-ID: <370002.patch.08ee1fe844ef@nixpkgs.nixlore.dev>
In-Reply-To: <370002@nixpkgs.nixlore.dev>
References: <370002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370002/commits/08ee1fe844ef2f48d04931229c4925d62f37db18
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last version before pydantic 2.0 dependency was added.
---
 pkgs/servers/home-assistant/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c49ceef951eb..f8b3d3f88bfd 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -122,6 +122,17 @@ let
         ];
       });
 
+      ollama = super.ollama.overridePythonAttrs (oldAttrs: rec {
+        version = "0.3.3";
+        src = fetchFromGitHub {
+          owner = "ollama";
+          repo = "ollama-python";
+          tag = "v${version}";
+          hash = "sha256-27OJwPvHBxCdaiHk8EQ2s1OeBzgsrzp1MjgKHNgvz+A=";
+        };
+        dependencies = with self; [ httpx ];
+      });
+
       openhomedevice = super.openhomedevice.overridePythonAttrs (oldAttrs: rec {
         version = "2.2";
         src = fetchFromGitHub {

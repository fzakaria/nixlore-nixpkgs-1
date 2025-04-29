From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-chat-exporter: 0.10.5 -> 0.12.0
Date: Tue, 29 Apr 2025 07:23:50 +0000
Message-ID: <402753.patch.bb3317553557@nixpkgs.nixlore.dev>
In-Reply-To: <402753@nixpkgs.nixlore.dev>
References: <402753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402753/commits/bb33175535573b926ad840e224a3529dc26ee0c4
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For further information about changes see the GitHub releases:
https://github.com/KnugiHK/WhatsApp-Chat-Exporter/releases
---
 pkgs/by-name/wh/whatsapp-chat-exporter/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index bf5633e48c30..8577be591b41 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -4,16 +4,19 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  version = "0.12.0";
+in
+python3Packages.buildPythonApplication {
   pname = "whatsapp-chat-exporter";
-  version = "0.10.5";
-  format = "setuptools";
+  inherit version;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KnugiHK";
     repo = "Whatsapp-Chat-Exporter";
     tag = version;
-    hash = "sha256-TPXQaWnUy+blTS+Tz84K6cxJu4+dLbT2Dl9SKqlhDHY=";
+    hash = "sha256-0FJZqqmuSA+te5lzi1okkmuT3s2JNX7uHoYl9ayNt/Q=";
   };
 
   propagatedBuildInputs = with python3Packages; [

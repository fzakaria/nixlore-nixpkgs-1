From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.gradio-client: 1.4.0 -> 1.5.3
Date: Mon, 06 Jan 2025 12:56:00 +0000
Message-ID: <371430.patch.d91e93daa437@nixpkgs.nixlore.dev>
In-Reply-To: <371430@nixpkgs.nixlore.dev>
References: <371430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371430/commits/d91e93daa437d02219dfd7599345ac83618f9441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/client.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 5809fc684420..beb94dd7eb25 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -24,11 +24,12 @@
   rich,
   tomlkit,
   gradio,
+  safehttpx,
 }:
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.4.0";
+  version = "1.5.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -38,9 +39,9 @@ buildPythonPackage rec {
     owner = "gradio-app";
     repo = "gradio";
     # not to be confused with @gradio/client@${version}
-    rev = "refs/tags/gradio_client@${version}";
+    tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-pS7yrqBuq/Pe7sEfReAM6OL2qFQVA+vWra36UuhyDkk=";
+    hash = "sha256-u4GQYtCeAMDqRRbZGtjfqIHwuHyxUpw6kRE75SJMALg=";
   };
   prePatch = ''
     cd client/python
@@ -75,6 +76,7 @@ buildPythonPackage rec {
     pydub
     rich
     tomlkit
+    safehttpx
     gradio.sans-reverse-dependencies
   ];
   # ensuring we don't propagate this intermediate build

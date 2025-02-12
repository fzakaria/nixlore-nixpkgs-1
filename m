From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.scim2-client: fix build
Date: Wed, 12 Feb 2025 10:52:37 +0000
Message-ID: <381426.patch.7bb6d75d5d09@nixpkgs.nixlore.dev>
In-Reply-To: <381426@nixpkgs.nixlore.dev>
References: <381426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381426/commits/7bb6d75d5d09b2f6ab90a82673556523c5d2469e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scim2-client/default.nix b/pkgs/development/python-modules/scim2-client/default.nix
index 4ccad9101413..47a056103ca8 100644
--- a/pkgs/development/python-modules/scim2-client/default.nix
+++ b/pkgs/development/python-modules/scim2-client/default.nix
@@ -12,6 +12,7 @@
   scim2-server,
   httpx,
   werkzeug,
+  cacert,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,7 @@ buildPythonPackage rec {
     pytest-asyncio
     scim2-server
     werkzeug
+    cacert
   ] ++ optional-dependencies.httpx;
 
   # Werkzeug returns 500, didn't deem it worth it to investigate

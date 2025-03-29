From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gidgethub: fix tests after httpx upgrade
Date: Sat, 29 Mar 2025 17:40:18 +0000
Message-ID: <394383.patch.5a48996bd7da@nixpkgs.nixlore.dev>
In-Reply-To: <394383@nixpkgs.nixlore.dev>
References: <394383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394383/commits/5a48996bd7dadd557d183cdb19f11d5fb31e41f0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gidgethub/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
index ac7549c9891e..a9fe489313d5 100644
--- a/pkgs/development/python-modules/gidgethub/default.nix
+++ b/pkgs/development/python-modules/gidgethub/default.nix
@@ -12,6 +12,7 @@
   importlib-resources,
   pytest-asyncio,
   pytest-tornasync,
+  cacert,
 }:
 
 buildPythonPackage rec {
@@ -42,6 +43,9 @@ buildPythonPackage rec {
     pytest-tornasync
   ];
 
+  # httpx 0.28+
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
   disabledTests = [
     # Require internet connection
     "test__request"

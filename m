From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python313Packages.webtest-aiohttp: fix build by replacing removed loop pytest fixture with event_loop
Date: Mon, 10 Feb 2025 14:15:50 +0000
Message-ID: <380908.patch.1f866cbd88b5@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/1f866cbd88b5b3cf5e0ad8613a91badea28dde8e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webtest-aiohttp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/webtest-aiohttp/default.nix b/pkgs/development/python-modules/webtest-aiohttp/default.nix
index 228dab2dae80..4958b0d53ebc 100644
--- a/pkgs/development/python-modules/webtest-aiohttp/default.nix
+++ b/pkgs/development/python-modules/webtest-aiohttp/default.nix
@@ -32,6 +32,12 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace test_webtest_aiohttp.py \
+      --replace-fail '(app, loop)' '(app, event_loop)' \
+      --replace-fail 'WebTestApp(app, loop=loop)' 'WebTestApp(app, loop=event_loop)'
+  '';
+
   propagatedBuildInputs = [ webtest ];
 
   nativeCheckInputs = [

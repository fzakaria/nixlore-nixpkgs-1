From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pysnow: patch tests, unbreak
Date: Fri, 08 Nov 2024 12:10:39 +0000
Message-ID: <354464.patch.226843be6a9f@nixpkgs.nixlore.dev>
In-Reply-To: <354464@nixpkgs.nixlore.dev>
References: <354464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354464/commits/226843be6a9f70eb803d5645467f0f95ec133231
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysnow/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pysnow/default.nix b/pkgs/development/python-modules/pysnow/default.nix
index 41c8764639c0..1a7c541daea0 100644
--- a/pkgs/development/python-modules/pysnow/default.nix
+++ b/pkgs/development/python-modules/pysnow/default.nix
@@ -58,6 +58,10 @@ buildPythonPackage rec {
       --replace 'ijson = "^2.5.1"' 'ijson = "*"' \
       --replace 'pytz = "^2019.3"' 'pytz = "*"' \
       --replace 'oauthlib = "^3.1.0"' 'oauthlib = "*"'
+
+    # https://github.com/rbw/pysnow/pull/201 doesn't apply via fetchpatch, so we recreate it
+    substituteInPlace tests/test_client.py tests/test_oauth_client.py tests/test_params_builder.py tests/test_resource.py \
+      --replace-fail "self.assertEquals" "self.assertEqual"
   '';
 
   pythonImportsCheck = [ "pysnow" ];

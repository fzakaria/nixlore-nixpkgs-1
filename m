From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyrad: fix poetry 2 compat
Date: Fri, 10 Jan 2025 16:26:51 +0000
Message-ID: <372697.patch.d64d41e216cb@nixpkgs.nixlore.dev>
In-Reply-To: <372697@nixpkgs.nixlore.dev>
References: <372697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372697/commits/d64d41e216cb3e45cd7559e1fe61dc35dca17c37
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
index fc4f14046019..a410c3345cde 100644
--- a/pkgs/development/python-modules/pyrad/default.nix
+++ b/pkgs/development/python-modules/pyrad/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-5SPVeBL1oMZ/XXgKch2Hbk6BRU24HlVl4oXZ2agF1h8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'repository =' 'Repository ='
+  '';
+
   nativeBuildInputs = [ poetry-core ];
 
   nativeCheckInputs = [ unittestCheckHook ];

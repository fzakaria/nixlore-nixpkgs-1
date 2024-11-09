From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.yowsup: fix build
Date: Sat, 09 Nov 2024 06:19:33 +0000
Message-ID: <354690.patch.c0ec6c8c3c3c@nixpkgs.nixlore.dev>
In-Reply-To: <354690@nixpkgs.nixlore.dev>
References: <354690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354690/commits/c0ec6c8c3c3c3d882d3c0565cb8d42e0a50b4d38
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yowsup/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
index 06612b963230..6667fe9ebfe4 100644
--- a/pkgs/development/python-modules/yowsup/default.nix
+++ b/pkgs/development/python-modules/yowsup/default.nix
@@ -33,6 +33,12 @@ buildPythonPackage rec {
   pythonRelaxDeps = true;
   pythonRemoveDeps = [ "argparse" ];
 
+  env = {
+    # make protobuf compatible with old versions
+    # https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
+    PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+  };
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];

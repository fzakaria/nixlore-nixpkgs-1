From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.consonance: fix build
Date: Sat, 09 Nov 2024 06:19:31 +0000
Message-ID: <354690.patch.c76f00a4efe6@nixpkgs.nixlore.dev>
In-Reply-To: <354690@nixpkgs.nixlore.dev>
References: <354690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354690/commits/c76f00a4efe648bf5521a11b87170bd65e87247d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/consonance/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/consonance/default.nix b/pkgs/development/python-modules/consonance/default.nix
index dca06fcf55d6..1ebca70b3d83 100644
--- a/pkgs/development/python-modules/consonance/default.nix
+++ b/pkgs/development/python-modules/consonance/default.nix
@@ -34,6 +34,12 @@ buildPythonPackage rec {
     })
   ];
 
+  env = {
+    # make protobuf compatible with old versions
+    # https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
+    PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+  };
+
   propagatedBuildInputs = [
     dissononce
     python-axolotl-curve25519

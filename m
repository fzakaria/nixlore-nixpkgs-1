From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.hawkauthlib: fix build
Date: Tue, 07 May 2024 21:29:56 +0000
Message-ID: <309945.patch.32e7e653c093@nixpkgs.nixlore.dev>
In-Reply-To: <309945@nixpkgs.nixlore.dev>
References: <309945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309945/commits/32e7e653c093bf3b124c9cc5eff8fcaf6dbefd03
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hawkauthlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hawkauthlib/default.nix b/pkgs/development/python-modules/hawkauthlib/default.nix
index 9df850b78829..2447cd65b368 100644
--- a/pkgs/development/python-modules/hawkauthlib/default.nix
+++ b/pkgs/development/python-modules/hawkauthlib/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     sha256 = "0mr1mpx4j9q7sch9arwfvpysnpf2p7ijy7072wilxm8pnj0bwvsi";
   };
 
+  postPatch = ''
+    substituteInPlace hawkauthlib/tests/test_* \
+      --replace-quiet "assertEquals" "assertEqual"
+  '';
+
   propagatedBuildInputs = [ requests webob ];
 
   meta = with lib; {

From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pybrowserid: fix build
Date: Tue, 07 May 2024 21:29:55 +0000
Message-ID: <309945.patch.148eb19e5e65@nixpkgs.nixlore.dev>
In-Reply-To: <309945@nixpkgs.nixlore.dev>
References: <309945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309945/commits/148eb19e5e651c6f0d1a2d153111e76481d8a0f2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybrowserid/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pybrowserid/default.nix b/pkgs/development/python-modules/pybrowserid/default.nix
index 1a4cd7c43058..35c47d2547bb 100644
--- a/pkgs/development/python-modules/pybrowserid/default.nix
+++ b/pkgs/development/python-modules/pybrowserid/default.nix
@@ -11,6 +11,11 @@ buildPythonPackage rec {
     sha256 = "1qvi79kfb8x9kxkm5lw2mp42hm82cpps1xknmsb5ghkwx1lpc8kc";
   };
 
+  postPatch = ''
+    substituteInPlace browserid/tests/test_* \
+      --replace-quiet "assertEquals" "assertEqual"
+  '';
+
   propagatedBuildInputs = [ requests ];
 
   nativeCheckInputs = [ mock ];

From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidgzip: unbreak by relaxing setuptools
Date: Sun, 27 Apr 2025 03:12:31 +0000
Message-ID: <402194.patch.ae041c486a53@nixpkgs.nixlore.dev>
In-Reply-To: <402194@nixpkgs.nixlore.dev>
References: <402194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402194/commits/ae041c486a53d62b74ee8407175d999bb73748af
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidgzip/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/rapidgzip/default.nix b/pkgs/development/python-modules/rapidgzip/default.nix
index ec89e760611b..03571013b444 100644
--- a/pkgs/development/python-modules/rapidgzip/default.nix
+++ b/pkgs/development/python-modules/rapidgzip/default.nix
@@ -20,6 +20,14 @@ buildPythonPackage rec {
     hash = "sha256-fTXwrxZXtAUakMPAwsDSQz886Dnbkw/b7T1lFt4qXfE=";
   };
 
+  postPatch = ''
+    # <72 is there to fix windows and pypy issues
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"setuptools >= 61.2, < 72",' \
+        '"setuptools",'
+  '';
+
   nativeBuildInputs = [
     cython
     nasm

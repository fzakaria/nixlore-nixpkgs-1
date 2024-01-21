From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sip: fix typo
Date: Sun, 21 Jan 2024 03:34:44 +0000
Message-ID: <282473.patch.df7ab7d1ddf6@nixpkgs.nixlore.dev>
In-Reply-To: <282473@nixpkgs.nixlore.dev>
References: <282473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282473/commits/df7ab7d1ddf6f4e151effea427fd99c9c7dcd186
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sip/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index ec9c843dc885..f552e52e5699 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-COZvdCWS64GKyP2kFz4u1kyfLUC3C+4R2xxJkSfZhFA=";
   };
 
+  postPatch = ''
+    substituteInPlace sipbuild/generator/outputs/code.py \
+      --replace SocstringSignature DocstringSignature
+  '';
+
   nativeBuildInputs = [
     setuptools
     wheel

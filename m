From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.diffusers: mark as broken on python 3.12
Date: Fri, 10 May 2024 12:32:35 +0000
Message-ID: <310570.patch.8945221d700e@nixpkgs.nixlore.dev>
In-Reply-To: <310570@nixpkgs.nixlore.dev>
References: <310570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310570/commits/8945221d700e5b1db2bd75b045deb68b208b239b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffusers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 39464efe47fd..1d353b3f93da 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -35,6 +35,7 @@
 , sentencepiece
 , torchsde
 , transformers
+, pythonAtLeast
 }:
 
 buildPythonPackage rec {
@@ -152,5 +153,8 @@ buildPythonPackage rec {
     changelog = "https://github.com/huggingface/diffusers/releases/tag/${src.rev}";
     license = licenses.asl20;
     maintainers = with maintainers; [ natsukium ];
+    # No python 3.12 support. This should be fixed in the next release.
+    # See https://github.com/huggingface/diffusers/issues/7809
+    broken = pythonAtLeast "3.12";
   };
 }

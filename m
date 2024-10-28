From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnatspec: fix darwin build after sdk rework
Date: Mon, 28 Oct 2024 09:47:57 +0000
Message-ID: <351847.patch.67bcc24659b7@nixpkgs.nixlore.dev>
In-Reply-To: <351847@nixpkgs.nixlore.dev>
References: <351847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351847/commits/67bcc24659b7a769ccbd8ae75da41986de59c798
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/276173523/nixlog/5/tail
---
 pkgs/development/libraries/libnatspec/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libnatspec/default.nix b/pkgs/development/libraries/libnatspec/default.nix
index 1ec57144b1a0..65ea9086dce1 100644
--- a/pkgs/development/libraries/libnatspec/default.nix
+++ b/pkgs/development/libraries/libnatspec/default.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ popt ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-liconv";
+  };
+
   propagatedBuildInputs = [ libiconv ];
 
   meta = with lib; {

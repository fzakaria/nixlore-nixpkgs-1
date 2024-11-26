From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: add test to make sure meta.position can be overridden
Date: Tue, 26 Nov 2024 05:28:50 +0000
Message-ID: <359191.patch.7e365434e19a@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191/commits/7e365434e19a0eca6acfe297b04e0cca050113bd
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Victor Engmark <victor@engmark.name>
---
 pkgs/test/overriding.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index a9fa482e4e58..ba2526d6d92c 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -22,6 +22,11 @@ let
         expr = (pkgs.hello.overrideAttrs { pname = "hello-overriden"; }).pname == "hello-overriden";
         expected = true;
       };
+      override-position = {
+        name = "override-position";
+        expr = (pkgs.hello.overrideAttrs (previousAttrs: { meta = previousAttrs.meta // { position = pkgs.cowsay.meta.position; }; })).meta.position == pkgs.cowsay.meta.position;
+        expected = true;
+      };
       overriding-using-only-attrset-no-final-attrs = {
         name = "overriding-using-only-attrset-no-final-attrs";
         expr = ((stdenvNoCC.mkDerivation { pname = "hello-no-final-attrs"; }).overrideAttrs { pname = "hello-no-final-attrs-overridden"; }).pname == "hello-no-final-attrs-overridden";

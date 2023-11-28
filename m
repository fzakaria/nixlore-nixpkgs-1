From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskellPackages.csound-sampler: unbreak
Date: Tue, 28 Nov 2023 18:08:07 +0000
Message-ID: <270705.patch.a56afd860cac@nixpkgs.nixlore.dev>
In-Reply-To: <270705@nixpkgs.nixlore.dev>
References: <270705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270705/commits/a56afd860cac7a59d5261581410e109a3c67604b
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c67f33c89114..0d49c7f1256d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -959,6 +959,13 @@ self: super: {
       editedCabalFile = null;
     }) super.csound-expression-opcodes;
 
+  csound-sampler =
+    assert super.csound-sampler.version == "0.0.10.1";
+    overrideCabal (drv: {
+      src = csound_src_git + "/csound-sampler";
+      editedCabalFile = null;
+    }) super.csound-sampler;
+
   # Make elisp files available at a location where people expect it.
   hindent = (overrideCabal (drv: {
     # We cannot easily byte-compile these files, unfortunately, because they

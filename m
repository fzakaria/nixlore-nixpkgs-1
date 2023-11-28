From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskellPackages.csound-expression-opcodes: unbreak
Date: Tue, 28 Nov 2023 18:08:05 +0000
Message-ID: <270705.patch.80c649c662a2@nixpkgs.nixlore.dev>
In-Reply-To: <270705@nixpkgs.nixlore.dev>
References: <270705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270705/commits/80c649c662a2010689a241737269bac06815fcd2
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7a121ac82b01..b610cf1ab77f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -943,6 +943,13 @@ self: super: {
       editedCabalFile = null;
     }) super.csound-expression;
 
+  csound-expression-opcodes =
+    assert super.csound-expression-opcodes.version == "0.0.5.1";
+    overrideCabal (drv: {
+      src = csound_src_git + "/csound-expression-opcodes";
+      editedCabalFile = null;
+    }) super.csound-expression-opcodes;
+
   # Make elisp files available at a location where people expect it.
   hindent = (overrideCabal (drv: {
     # We cannot easily byte-compile these files, unfortunately, because they

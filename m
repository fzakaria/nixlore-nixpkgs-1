From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.proto3-wire: support tasty-quickcheck 0.11
Date: Sat, 18 Jan 2025 22:56:36 +0000
Message-ID: <374900.patch.0d3cdffc196c@nixpkgs.nixlore.dev>
In-Reply-To: <374900@nixpkgs.nixlore.dev>
References: <374900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374900/commits/0d3cdffc196c7ea465168952d3bd8aff3554fada
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32c8b9917678..207d2f3ab7b9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3016,6 +3016,12 @@ self: super: {
       '' + (drv.postPatch or "");
     }) (doJailbreak (addExtraLibrary pkgs.pkg-config (addExtraLibrary pkgs.poppler super.pdftotext)));
 
+  proto3-wire = appendPatch (fetchpatch {
+    # https://github.com/awakesecurity/proto3-wire/pull/109
+    url = "https://github.com/awakesecurity/proto3-wire/commit/b32f3db6f8d36ea0708fb2f371f62d439ea45b42.patch";
+    hash = "sha256-EGFyk3XawU0+zk299WGwFKB2uW9eJrCDM6NgfIKWgRY=";
+  }) super.proto3-wire;
+
   # 2024-07-27: building test component requires non-trivial custom build steps
   # https://github.com/awakesecurity/proto3-suite/blob/bec9d40e2767143deed5b2d451197191f1d8c7d5/nix/overlays/haskell-packages.nix#L311
   proto3-suite = lib.pipe super.proto3-suite [

From: "cyewashish" <wawashish@cyekaivy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktplcExtRefToFetchArgs.nix: Allow custom asset name
Date: Thu, 03 Oct 2024 22:05:26 +0000
Message-ID: <346262.patch.bc3e388887b9@nixpkgs.nixlore.dev>
In-Reply-To: <346262@nixpkgs.nixlore.dev>
References: <346262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346262/commits/bc3e388887b90cdfdfbe28fac947f8a9c9cf8396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/mktplcExtRefToFetchArgs.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
index 4f947a493542..7872fec0166d 100644
--- a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
+++ b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
@@ -5,12 +5,13 @@
   arch ? "",
   sha256 ? "",
   hash ? "",
+  asset ? "Microsoft.VisualStudio.Services.VSIXPackage",
 }:
 let
   archurl = (if arch == "" then "" else "?targetPlatform=${arch}");
 in
 {
-  url = "https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage${archurl}";
+  url = "https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname/${asset}${archurl}";
   inherit sha256 hash;
   # The `*.vsix` file is in the end a simple zip file. Change the extension
   # so that existing `unzip` hooks takes care of the unpacking.

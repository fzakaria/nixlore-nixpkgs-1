From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] darwin."10.13.6".xnu: Adopt
Date: Fri, 08 Dec 2023 22:31:22 +0000
Message-ID: <273016.patch.756a13b4d510@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/756a13b4d51020a8dba03c0a034ffb095f1d32a3
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index 0e3fd319d893..342ada859c9b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -147,6 +147,10 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
   '';
 
   appleHeaders = builtins.readFile ./headers-10.13.6.txt;
+
+  meta = {
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 } // lib.optionalAttrs headersOnly {
   HOST_CODESIGN = "echo";
   HOST_CODESIGN_ALLOCATE = "echo";

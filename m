From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:05 +0000
Message-ID: <594068.patch.253461bb4e7f@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/253461bb4e7f8236641fb5bc586c02b21cddcab4
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 5196c0d3e281..718d7641644f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -116,7 +116,7 @@ lib.makeScope pkgs.newScope (
       stdenv.mkDerivation (
         (removeAttrs args [ "name" ])
         // {
-          pos = builtins.unsafeGetAttrPos "name" args;
+          pos = args.pos or builtins.unsafeGetAttrPos "name" args;
           pname = "php-${name}";
           extensionName = extName;
 

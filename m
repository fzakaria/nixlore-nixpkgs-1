From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] runme: 3.7.1 -> 3.8.3
Date: Sun, 06 Oct 2024 05:13:43 +0000
Message-ID: <346800.patch.d1157d70bc9d@nixpkgs.nixlore.dev>
In-Reply-To: <346800@nixpkgs.nixlore.dev>
References: <346800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346800/commits/d1157d70bc9dd258e2dddd49a82284f5abd3623d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ru/runme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runme/package.nix b/pkgs/by-name/ru/runme/package.nix
index ad927591f656..c99a6645227a 100644
--- a/pkgs/by-name/ru/runme/package.nix
+++ b/pkgs/by-name/ru/runme/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "runme";
-  version = "3.7.1";
+  version = "3.8.3";
 
   src = fetchFromGitHub {
     owner = "stateful";
     repo = "runme";
     rev = "v${version}";
-    hash = "sha256-b1HP5JCtQFA0+GIkMswb8o3k9zbD5sLrLR7yz8UivLk=";
+    hash = "sha256-AnGh1Kg3CV4UkEwZ81QMeIf9whdeCglmCbfp8DC6N30=";
   };
 
   vendorHash = "sha256-qOM66jiSjAU5e6eGrM8kgJxWJzxwgHpLadx5pTjNFOs=";
@@ -53,7 +53,7 @@ buildGoModule rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   postPatch = ''
-    substituteInPlace testdata/{categories/basic,runall/basic,script/basic}.txtar \
+    substituteInPlace testdata/{flags/fmt,prompts/basic,runall/basic,script/basic,tags/categories}.txtar \
       --replace-fail /bin/bash "${runtimeShell}"
   '';
 

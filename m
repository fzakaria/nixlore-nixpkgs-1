From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] psutils: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:33 +0000
Message-ID: <601308.patch.debda4fb5168@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/debda4fb5168e49f7ba99eedeceb61ab311687c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psutils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ps/psutils/package.nix b/pkgs/by-name/ps/psutils/package.nix
index 61fab899a8d9..faf315084956 100644
--- a/pkgs/by-name/ps/psutils/package.nix
+++ b/pkgs/by-name/ps/psutils/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   perl,
 }:
@@ -14,6 +15,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OFPreVhLqPvieoFUJbZan38Vsljg1DoFqFa9t11YiuQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of getafm and showchar
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     sed -i 's/void main/int main/' *.c
   '';

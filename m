From: "AcmeLabRat" <AcmeLabRat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: Fix UI language selection in virtualbox
Date: Thu, 12 Dec 2024 20:56:35 +0000
Message-ID: <364717.patch.dc8aa241bac7@nixpkgs.nixlore.dev>
In-Reply-To: <364717@nixpkgs.nixlore.dev>
References: <364717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364717/commits/dc8aa241bac74582e6dfc4294af5a476542e34e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2faaf8f4289e291302b4f546d0ca8c40ba1035a8)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index a7b091013ae7..8c2a9f7e6f2c 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -362,7 +362,8 @@ stdenv.mkDerivation (finalAttrs: {
         ln -s $libexec/icons/$size/*.png $out/share/icons/hicolor/$size/apps
       done
       # Translation
-      ln -sv $libexec/nls "$out/share/virtualbox"
+      mkdir -p "$out/share/virtualbox"
+      ln -sv $libexec/nls "$out/share/virtualbox/nls"
     ''}
 
     ${optionalString withModsrc ''

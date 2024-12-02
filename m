From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gopass: add updateScript
Date: Mon, 02 Dec 2024 02:49:31 +0000
Message-ID: <360950.patch.8780e5fb89ad@nixpkgs.nixlore.dev>
In-Reply-To: <360950@nixpkgs.nixlore.dev>
References: <360950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360950/commits/8780e5fb89ad77fb99532ae898e2af0b57f6c21c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 070aa5beebc8..56281de02ee4 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -10,6 +10,7 @@
   xclip,
   wl-clipboard,
   passAlias ? false,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -67,6 +68,8 @@ buildGoModule rec {
   '';
   passthru = {
     inherit wrapperPath;
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {

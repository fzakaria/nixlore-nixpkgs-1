From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] non: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:14:27 +0000
Message-ID: <601211.patch.a492db6bdf01@nixpkgs.nixlore.dev>
In-Reply-To: <601211@nixpkgs.nixlore.dev>
References: <601211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601211/commits/a492db6bdf012be93a20e346cfe2240a917caab0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/non/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/no/non/package.nix b/pkgs/by-name/no/non/package.nix
index 9fa7a40848d5..8fd69175fc10 100644
--- a/pkgs/by-name/no/non/package.nix
+++ b/pkgs/by-name/no/non/package.nix
@@ -30,7 +30,11 @@ stdenv.mkDerivation {
     hash = "sha256-iMJNMDytNXpEkUhL0RILSd25ixkm8HL/edtOZta0Pf4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    ntk # ntk-fluid
     pkg-config
     wafHook
   ];

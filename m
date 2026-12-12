From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] grb: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:02:14 +0000
Message-ID: <601295.patch.e40c812898eb@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295/commits/e40c812898ebb17f2b392f369fc3f530ea96a79f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grb/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gr/grb/package.nix b/pkgs/by-name/gr/grb/package.nix
index 83865fea8a90..699f83cdd3bc 100644
--- a/pkgs/by-name/gr/grb/package.nix
+++ b/pkgs/by-name/gr/grb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation {
@@ -15,6 +16,12 @@ stdenv.mkDerivation {
     sha256 = "sha256-hQ21DXnkBJVCgGXQKDR+DjaDC3RXS2pNmSLDoHvHA4E=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/grb
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ];

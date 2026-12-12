From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] psql2csv: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:35 +0000
Message-ID: <601313.patch.d849d2f3b8d4@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/d849d2f3b8d4297f970483da20dd07b674dd2c23
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psql2csv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ps/psql2csv/package.nix b/pkgs/by-name/ps/psql2csv/package.nix
index 3571562a545b..3f6edac505bc 100644
--- a/pkgs/by-name/ps/psql2csv/package.nix
+++ b/pkgs/by-name/ps/psql2csv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   coreutils,
   gnused,
   postgresql,
@@ -19,8 +20,14 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-XIdZ2+Jlw2JLn4KXD9h3+xXymu4FhibAfp5uGGkVwLQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of the wrapped psql2csv
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
 

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] trino-cli: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:04:32 +0000
Message-ID: <601249.patch.24a67ae5f555@nixpkgs.nixlore.dev>
In-Reply-To: <601249@nixpkgs.nixlore.dev>
References: <601249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601249/commits/24a67ae5f555ced3b6c208c44abd485b1eeaef8f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trino-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tr/trino-cli/package.nix b/pkgs/by-name/tr/trino-cli/package.nix
index 6bf706c5207c..e8824f98e167 100644
--- a/pkgs/by-name/tr/trino-cli/package.nix
+++ b/pkgs/by-name/tr/trino-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   jre_headless,
   makeWrapper,
 }:
@@ -12,8 +13,14 @@ stdenv.mkDerivation rec {
 
   jarfilename = "${pname}-${version}-executable.jar";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of the shell stub at the start of the executable jar
+  buildInputs = [ bashNonInteractive ];
+
   src = fetchurl {
     url = "mirror://maven/io/trino/${pname}/${version}/${jarfilename}";
     sha256 = "sha256-/k6cf7VpzWdnOvoWIpRfYwjh5ZvbglQZNSuAiHZhdXs=";

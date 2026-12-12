From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] blast-bin: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:39:40 +0000
Message-ID: <601194.patch.1b187b8bd9aa@nixpkgs.nixlore.dev>
In-Reply-To: <601194@nixpkgs.nixlore.dev>
References: <601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601194/commits/1b187b8bd9aaa76e17c4534d5f234d0a71e1aa17
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blast-bin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/blast-bin/package.nix b/pkgs/by-name/bl/blast-bin/package.nix
index a6a5151ac050..393ddb50a5d6 100644
--- a/pkgs/by-name/bl/blast-bin/package.nix
+++ b/pkgs/by-name/bl/blast-bin/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   python3,
   perl,
   blast,
@@ -36,9 +37,13 @@ in
 stdenv.mkDerivation {
   inherit pname version src;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of get_species_taxids.sh
     python3
     perl
   ]

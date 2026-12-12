From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] noweb: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:41:00 +0000
Message-ID: <601271.patch.441b5ba837b7@nixpkgs.nixlore.dev>
In-Reply-To: <601271@nixpkgs.nixlore.dev>
References: <601271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601271/commits/441b5ba837b703b360fd0d4ec96578cb5d0135bf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noweb/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/noweb/package.nix b/pkgs/by-name/no/noweb/package.nix
index 4d59bb8e3e5a..fceaf9772d54 100644
--- a/pkgs/by-name/no/noweb/package.nix
+++ b/pkgs/by-name/no/noweb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   nawk,
   groff,
   icon-lang,
@@ -31,8 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace '`./gitversion`' '${finalAttrs.src.rev}'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ groff ] ++ lib.optionals useIcon [ icon-lang ];
-  buildInputs = [ nawk ];
+  buildInputs = [
+    bashNonInteractive # Shebangs of the scripts and Icon programs
+    nawk
+  ];
 
   preBuild = ''
     mkdir -p "$out/lib/noweb"

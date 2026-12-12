From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mediawiki: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:07 +0000
Message-ID: <601098.patch.6b7def96c5bd@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/6b7def96c5bd741dc417c78521f2b706fe3e3f1b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediawiki/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
index ecc64527600b..38aecb939c07 100644
--- a/pkgs/by-name/me/mediawiki/package.nix
+++ b/pkgs/by-name/me/mediawiki/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   nixosTests,
+  bashNonInteractive,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,6 +15,13 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-x0mHzC2nyIw2RMEGomTMVYwwJvL5rWMqNGWSWvs6E5U=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the extension and maintenance scripts
+  ];
+
   patches = [
     # NixOS runs the update script on every start as we might need to run some migrations.
     # Normally this clears all active sessions, for usability we do not do that.

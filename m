From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythia: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:23:53 +0000
Message-ID: <601010.patch.4c8d761f6429@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010/commits/4c8d761f642963c3dc51aec62c5ef43b9c4bbd08
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pythia/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/py/pythia/package.nix b/pkgs/by-name/py/pythia/package.nix
index cbb0fa60c5dc..edaf9e4c61e0 100644
--- a/pkgs/by-name/py/pythia/package.nix
+++ b/pkgs/by-name/py/pythia/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   boost,
   fastjet,
@@ -26,8 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GuVR0U2sSV3f5rNEeSA16+QQ/mxgBNRKM14Ozg50Wt8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ rsync ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
   buildInputs = [
+    bashNonInteractive # Shebangs of pythia8-config and runmains
     boost
     fastjet
     hepmc

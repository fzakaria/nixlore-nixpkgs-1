From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cockpit-zfs: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 16:33:26 +0000
Message-ID: <601421.patch.626986391a4c@nixpkgs.nixlore.dev>
In-Reply-To: <601421@nixpkgs.nixlore.dev>
References: <601421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601421/commits/626986391a4cfd0f3c2c321f13fc3a044baebf3a
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-zfs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
index d6628963a625..36e56f743a09 100644
--- a/pkgs/by-name/co/cockpit-zfs/package.nix
+++ b/pkgs/by-name/co/cockpit-zfs/package.nix
@@ -1,6 +1,7 @@
 {
   acl,
   bash,
+  bashNonInteractive,
   cockpit,
   coreutils,
   fetchFromGitHub,
@@ -47,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nm3iHf9Rm5JFKzH0HAvglkQPFIV6Fl1e9WvNdqevTug=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     nodejs
@@ -55,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     yarn-berry.yarnBerryConfigHook
   ];
 
+  # Shebangs of the zed.d scripts
+  buildInputs = [ bashNonInteractive ];
+
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
   passthru.updateScript = nix-update-script { };

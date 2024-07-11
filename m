From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] qodem: 1.0.1 -> 1.0.1-unstable-2022-02-12
Date: Thu, 11 Jul 2024 23:21:05 +0000
Message-ID: <326402.patch.187349ba0bcf@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/187349ba0bcf05c2f77c19fe47849ac0d4d59ec6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to new GitLab repository and pin the last commit.

The upstream repository is archived, so it’s unlikely there’ll
ever be another update.
---
 pkgs/by-name/qo/qodem/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qo/qodem/package.nix b/pkgs/by-name/qo/qodem/package.nix
index 87fa8727cd7a..68980e57b8a5 100644
--- a/pkgs/by-name/qo/qodem/package.nix
+++ b/pkgs/by-name/qo/qodem/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   autoreconfHook,
   ncurses,
   SDL,
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qodem";
-  version = "1.0.1";
+  version = "1.0.1-unstable-2022-02-12";
 
-  src = fetchFromGitHub {
-    owner = "klamonte";
+  src = fetchFromGitLab {
+    owner = "AutumnMeowMeow";
     repo = "qodem";
-    rev = "v${finalAttrs.version}";
-    sha256 = "NAdcTVmNrDa3rbsbxJxFoI7sz5NK5Uw+TbP+a1CdB+Q=";
+    rev = "69cc7458ef23243f790348a4cc503a8173008e55";
+    hash = "sha256-Ocb2inuxeDOfqge+h7pHL9I9Kn72Mgi8Eq179/58alk=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       terminal screen features of Qmodem over both modem and Internet
       connections.
     '';
+    changelog = "${finalAttrs.src.meta.homepage}-/blob/${finalAttrs.src.rev}/ChangeLog";
     maintainers = with lib.maintainers; [ embr ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.publicDomain;

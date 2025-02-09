From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-ge-bin: allow overriding display name in steam
Date: Sun, 09 Feb 2025 18:44:31 +0000
Message-ID: <380696.patch.f3070a32ff8e@nixpkgs.nixlore.dev>
In-Reply-To: <380696@nixpkgs.nixlore.dev>
References: <380696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380696/commits/f3070a32ff8e4323d61c188f6ea14107c14edac0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 930725442efd7864c46d47154919f12bb5f0f43c)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index f532a8511d5e..0108c96130d0 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -3,6 +3,9 @@
   stdenvNoCC,
   fetchzip,
   writeScript,
+  # Can be overriden to alter the display name in steam
+  # This could be useful if multiple versions should be installed together
+  steamDisplayName ? "GE-Proton",
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-ge-bin";
@@ -39,9 +42,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   preFixup = ''
     substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
-      --replace-fail "${finalAttrs.version}" "GE-Proton"
+      --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
     substituteInPlace "$steamcompattool/proton" \
-      --replace-fail "${finalAttrs.version}" "GE-Proton"
+      --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
   '';
 
   /*

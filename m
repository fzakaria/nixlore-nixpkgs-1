From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proton-ge-bin: Automate switching to new GE-Proton version after update
Date: Mon, 02 Dec 2024 11:15:36 +0000
Message-ID: <361054.patch.be7a7ebde869@nixpkgs.nixlore.dev>
In-Reply-To: <361054@nixpkgs.nixlore.dev>
References: <361054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361054/commits/be7a7ebde8696a824bb02dc447ad7e66d98d2678
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proton-ge-bin: Automate switching to new GE-Proton version after update

This changes the version as steam sees it to just be "GE-Proton", so after setting it once in the steam UI, it always points to the most recent version and doesn't have to be changed manually after updates anymore.

(cherry picked from commit bba005b8236787c3a42f8e8a0bd4bbb951d489f3)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 46132abca027..1c7af402c372 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -25,7 +25,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Also leave some breadcrumbs in the file.
     echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
 
-    ln -s $src $steamcompattool
+    mkdir $steamcompattool
+    ln -s $src/* $steamcompattool
+    rm $steamcompattool/{compatibilitytool.vdf,proton,version}
+    cp $src/{compatibilitytool.vdf,proton,version} $steamcompattool
+
+    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/compatibilitytool.vdf
+    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/proton
+    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/version
 
     runHook postBuild
   '';

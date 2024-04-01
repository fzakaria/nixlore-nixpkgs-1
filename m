From: "Serg" <reznov90210@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: add symlink to localization files
Date: Mon, 01 Apr 2024 08:09:19 +0000
Message-ID: <300641.patch.fe1d4b8ce389@nixpkgs.nixlore.dev>
In-Reply-To: <300641@nixpkgs.nixlore.dev>
References: <300641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300641/commits/fe1d4b8ce389a2a70dba5ec30e894bcbd5b648f9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3bd3f9474c5533754c0de794cc2ca85e9d7c326)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 6b590182d9e7..051838648686 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -210,6 +210,8 @@ in stdenv.mkDerivation {
         mkdir -p $out/share/icons/hicolor/$size/apps
         ln -s $libexec/icons/$size/*.png $out/share/icons/hicolor/$size/apps
       done
+      # Translation
+      ln -sv $libexec/nls "$out/share/virtualbox"
     ''}
 
     cp -rv out/linux.*/${buildType}/bin/src "$modsrc"

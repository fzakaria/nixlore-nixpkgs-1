From: "Bart Trojanowski" <bart@jukie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silence the noBrokenSymlinks during lldb build
Date: Sun, 09 Feb 2025 16:42:27 +0000
Message-ID: <380669.patch.cefebda972d4@nixpkgs.nixlore.dev>
In-Reply-To: <380669@nixpkgs.nixlore.dev>
References: <380669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380669/commits/cefebda972d43d8c86227d1a688bf272bb675223
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ERROR: noBrokenSymlinks: the symlink /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/bin/lldb-argdumper
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
---
 pkgs/development/compilers/llvm/common/lldb.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
index f4a131c47620..bb2480b1c091 100644
--- a/pkgs/development/compilers/llvm/common/lldb.nix
+++ b/pkgs/development/compilers/llvm/common/lldb.nix
@@ -149,6 +149,11 @@ stdenv.mkDerivation (rec {
     ln -s $out/bin/*${if lib.versionAtLeast release_version "18" then vscodeExt.name else "-vscode"} $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
   '';
 
+  fixupPhase = ''
+    # fix noBrokenSymlinks ERROR
+    rm -v -f $out/lib/python3.12/site-packages/lldb/lldb-argdumper
+  '';
+
   passthru.vscodeExtName = vscodeExt.name;
   passthru.vscodeExtPublisher = "llvm";
   passthru.vscodeExtUniqueId = "llvm-org.${vscodeExt.name}-${vscodeExt.version}";

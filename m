From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add a gdb wrapper capable of lazy loading pwndbg's gdbinit.py
Date: Mon, 29 Apr 2024 02:44:49 +0000
Message-ID: <307609.patch.36510c0acc21@nixpkgs.nixlore.dev>
In-Reply-To: <307609@nixpkgs.nixlore.dev>
References: <307609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307609/commits/36510c0acc2123efc910eb5f42bbc3be246b5112
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwndbg/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwndbg/package.nix b/pkgs/by-name/pw/pwndbg/package.nix
index 2967130b7fd1..51c4e73d805d 100644
--- a/pkgs/by-name/pw/pwndbg/package.nix
+++ b/pkgs/by-name/pw/pwndbg/package.nix
@@ -4,8 +4,8 @@
 , fetchFromGitHub
 , makeWrapper
 , gdb
+,
 }:
-
 let
   pwndbg-py = python3.pkgs.pwndbg;
 
@@ -13,7 +13,8 @@ let
 
   binPath = lib.makeBinPath ([
     python3.pkgs.pwntools # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/wrappers/checksec.py#L8
-  ] ++ lib.optionals stdenv.isLinux [
+  ]
+  ++ lib.optionals stdenv.isLinux [
     python3.pkgs.ropper # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/commands/ropper.py#L30
     python3.pkgs.ropgadget # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/commands/rop.py#L32
   ]);
@@ -40,7 +41,13 @@ stdenv.mkDerivation rec {
     makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
       --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
       --prefix PATH : ${binPath} \
+      --set PYTHONPATH ${pythonPath}
+
+    makeWrapper ${gdb}/bin/gdb $out/bin/gdb-with-pwndbg-env \
+      --add-flags "-q" \
+      --prefix PATH : ${binPath} \
       --set PYTHONPATH ${pythonPath} \
+      --set PWNDBG_VENV_PATH PWNDBG_PLEASE_SKIP_VENV
 
     runHook postInstall
   '';

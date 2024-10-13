From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Use makeBinPath
Date: Sun, 13 Oct 2024 10:21:25 +0000
Message-ID: <348231.patch.36010a1bf69c@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/36010a1bf69c907c861601ab20823c3adcd1d1e7
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index 0fad58da5edb..9c17f756e92b 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -50,7 +50,18 @@ stdenv.mkDerivation {
 
     # Wrap nixedit to include the necessary dependencies in PATH
     wrapProgram $out/bin/nixedit --prefix PATH : \
-      "${bash}/bin:${coreutils}/bin:${nix-tree}/bin:${jq}/bin:${micro}/bin:${git}/bin:${fzf}/bin:${dialog}/bin"
+      "${
+        lib.makeBinPath [
+          bash
+          coreutils
+          nix-tree
+          jq
+          micro
+          git
+          fzf
+          dialog
+        ]
+      }"
   '';
 
   doInstallCheck = true;

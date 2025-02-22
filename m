From: "Patrick Widmer" <patrick.widmer@ergon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hareThirdParty.hare-ssh: enable auto-update
Date: Sat, 22 Feb 2025 10:35:45 +0000
Message-ID: <384200.patch.8507654d3254@nixpkgs.nixlore.dev>
In-Reply-To: <384200@nixpkgs.nixlore.dev>
References: <384200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384200/commits/8507654d32544da463fddcce334a8c75c129d3a6
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-ssh/default.nix     | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
index bf6e043fb977..eaa6fece4571 100644
--- a/pkgs/development/hare-third-party/hare-ssh/default.nix
+++ b/pkgs/development/hare-third-party/hare-ssh/default.nix
@@ -2,32 +2,40 @@
   fetchFromSourcehut,
   hareHook,
   lib,
+  nix-update-script,
   stdenv,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  inherit (lib) licenses;
+  inherit (lib.maintainers) patwid;
+
+  version = "0.24.0";
+in
+stdenv.mkDerivation {
   pname = "hare-ssh";
-  version = "0-unstable-2023-11-16";
+  inherit version;
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-ssh";
-    rev = "c6a39e37ba4a42721594e0a907fe016f8e2198a8";
+    rev = version;
     hash = "sha256-I43TLPoImBsvkgV3hDy9dw0pXVt4ezINnxFtEV9P2/M=";
   };
 
   nativeBuildInputs = [ hareHook ];
 
-  makeFlags = [ "PREFIX=${builtins.placeholder "out"}" ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
   doCheck = true;
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://git.sr.ht/~sircmpwn/hare-ssh/";
     description = "SSH client & server protocol implementation for Hare";
-    license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ patwid ];
-
+    license = licenses.mpl20;
+    maintainers = [ patwid ];
     inherit (hareHook.meta) platforms badPlatforms;
   };
-})
+}

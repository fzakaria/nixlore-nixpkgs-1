From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hcp: wrap called binaries in PATH
Date: Tue, 04 Feb 2025 01:21:59 +0000
Message-ID: <379223.patch.e2abd81289d9@nixpkgs.nixlore.dev>
In-Reply-To: <379223@nixpkgs.nixlore.dev>
References: <379223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379223/commits/e2abd81289d94881c765e3ecc39ab4d1b7111d64
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcp/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
index 1ddfcfc85a51..e4752fc202f2 100644
--- a/pkgs/by-name/hc/hcp/package.nix
+++ b/pkgs/by-name/hc/hcp/package.nix
@@ -2,8 +2,10 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  getent,
+  makeBinaryWrapper,
   nix-update-script,
-  hcp,
+  xdg-utils,
 }:
 
 buildGoModule rec {
@@ -19,10 +21,23 @@ buildGoModule rec {
 
   vendorHash = "sha256-/Nf180odZB5X3Fj4cfz0TdYEfGKtkkh4qI9eRfz+meQ=";
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   preCheck = ''
     export HOME=$TMPDIR
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/hcp \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          getent
+          # Uses xdg-open for links in `hcp auth login`, etc.
+          xdg-utils
+        ]
+      }
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] script-directory: fix cross patching
Date: Thu, 01 May 2025 00:29:19 +0000
Message-ID: <403184.patch.875bb5859515@nixpkgs.nixlore.dev>
In-Reply-To: <403184@nixpkgs.nixlore.dev>
References: <403184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403184/commits/875bb58595158f0e82586f1c12e8968d5440091a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/script-directory/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/script-directory/package.nix b/pkgs/by-name/sc/script-directory/package.nix
index 5d9bbca76acc..a57e15a442cf 100644
--- a/pkgs/by-name/sc/script-directory/package.nix
+++ b/pkgs/by-name/sc/script-directory/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   patsh,
+  coreutils,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -22,10 +23,13 @@ stdenvNoCC.mkDerivation rec {
     patsh
   ];
 
+  # needed for cross
+  buildInputs = [ coreutils ];
+
   installPhase = ''
     runHook preInstall
 
-    patsh -f sd
+    patsh -f sd -s ${builtins.storeDir} --path "$HOST_PATH"
     install -Dt "$out/bin" sd
     installShellCompletion --zsh _sd
 

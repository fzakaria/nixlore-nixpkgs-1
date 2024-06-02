From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylock: fix pam file to use login service
Date: Sun, 02 Jun 2024 14:06:35 +0000
Message-ID: <316673.patch.73070effca15@nixpkgs.nixlore.dev>
In-Reply-To: <316673@nixpkgs.nixlore.dev>
References: <316673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316673/commits/73070effca150676369f68a679a65e8788e23943
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos does not have `system-auth`, so update the default pam service to `login`.
---
 pkgs/by-name/wa/waylock/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waylock/package.nix b/pkgs/by-name/wa/waylock/package.nix
index a4b8facf555d..68de2b609edf 100644
--- a/pkgs/by-name/wa/waylock/package.nix
+++ b/pkgs/by-name/wa/waylock/package.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     "${finalAttrs.deps}"
   ];
 
+  preBuild = ''
+    substituteInPlace pam.d/waylock --replace-fail "system-auth" "login"
+  '';
+
   passthru.updateScript = ./update.nu;
 
   meta = {

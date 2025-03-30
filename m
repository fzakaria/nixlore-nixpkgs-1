From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gprbuild-boot: disable PIE hardening
Date: Sun, 30 Mar 2025 13:35:45 +0000
Message-ID: <394614.patch.65fb955f1d75@nixpkgs.nixlore.dev>
In-Reply-To: <394614@nixpkgs.nixlore.dev>
References: <394614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394614/commits/65fb955f1d759e674d18db72ca1481d7c637d068
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is usually fixable, but the build system is inscrutable.
---
 pkgs/development/ada-modules/gprbuild/boot.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
index 0fd3f3c5e8e9..ef6f05fdb297 100644
--- a/pkgs/development/ada-modules/gprbuild/boot.nix
+++ b/pkgs/development/ada-modules/gprbuild/boot.nix
@@ -62,6 +62,10 @@ stdenv.mkDerivation {
     ./gpr-project-darwin-rpath-hook.sh
   ];
 
+  # ld: ./unicode.o: relocation R_X86_64_32S against symbol `unicode__valid_basechar' can not be used when making a PIE object; recompile with -fPIE
+  # ld: failed to set dynamic section sizes: bad value
+  hardeningDisable = [ "pie" ];
+
   installPhase = ''
     runHook preInstall
 

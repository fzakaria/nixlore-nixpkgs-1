From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkstyle: add nix-update-script
Date: Tue, 01 Apr 2025 23:56:37 +0000
Message-ID: <395335.patch.a1f6ee9d284c@nixpkgs.nixlore.dev>
In-Reply-To: <395335@nixpkgs.nixlore.dev>
References: <395335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395335/commits/a1f6ee9d284c97fb5b1d28d61de6eabcd7826472
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkstyle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
index a9aebdb4fa34..03ada727ad34 100644
--- a/pkgs/by-name/ch/checkstyle/package.nix
+++ b/pkgs/by-name/ch/checkstyle/package.nix
@@ -4,6 +4,7 @@
   makeBinaryWrapper,
   jre,
   maven,
+  nix-update-script,
 }:
 
 maven.buildMavenPackage rec {
@@ -38,6 +39,8 @@ maven.buildMavenPackage rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Checks Java source against a coding standard";
     mainProgram = "checkstyle";

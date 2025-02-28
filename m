From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uwsm: stop propagating wrapped tools
Date: Fri, 28 Feb 2025 23:15:03 +0000
Message-ID: <385933.patch.a2ca3c1ee914@nixpkgs.nixlore.dev>
In-Reply-To: <385933@nixpkgs.nixlore.dev>
References: <385933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385933/commits/a2ca3c1ee91486525381c42d4644fe92528e0368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwsm/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index f7fa5744ad30..4cd50034d8c4 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     scdoc
   ];
 
-  propagatedBuildInputs = [
+  buildInputs = [
     util-linux # waitpid
     newt # whiptail
     libnotify # notify
@@ -67,9 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall =
     let
-      wrapperArgs = ''
-        --suffix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"
-      '';
+      wrapperArgs = "--suffix PATH : ${lib.makeBinPath finalAttrs.buildInputs}";
     in
     ''
       wrapProgram $out/bin/uwsm ${wrapperArgs}

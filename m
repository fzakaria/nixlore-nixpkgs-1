From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fontconfig: add man pages checks
Date: Wed, 23 Apr 2025 06:30:31 +0000
Message-ID: <401037.patch.f80a788128b2@nixpkgs.nixlore.dev>
In-Reply-To: <401037@nixpkgs.nixlore.dev>
References: <401037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401037/commits/f80a788128b2f8235b62f08cc1b4eed3077b308a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 8c1f058317ac..b51a835d6103 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -100,6 +100,16 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "bin"}/bin/fc-list";
   versionCheckProgramArg = "--version";
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    [ -d "$bin/share/man/man1" ]
+    [ -d "$bin/share/man/man5" ]
+    echo "man pages exist"
+
+    runHook postInstallCheck
+  '';
+
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {

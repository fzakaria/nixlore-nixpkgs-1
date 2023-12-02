From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qMasterPassword.tests: init version test
Date: Sat, 02 Dec 2023 12:39:04 +0000
Message-ID: <271652.patch.90d5382750b6@nixpkgs.nixlore.dev>
In-Reply-To: <271652@nixpkgs.nixlore.dev>
References: <271652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271652/commits/90d5382750b6f6923dbb9f25766367011230b941
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qMasterPassword/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
index a2be621ad149..436c1fc70377 100644
--- a/pkgs/applications/misc/qMasterPassword/default.nix
+++ b/pkgs/applications/misc/qMasterPassword/default.nix
@@ -10,6 +10,8 @@
 , openssl
 , libscrypt
 , wrapQtAppsHook
+, testers
+, qMasterPassword
 , x11Support ? true
 , waylandSupport ? false
 }:
@@ -49,6 +51,13 @@ stdenv.mkDerivation rec {
     cp ./translations/translation_pl.qm $out/share/qMasterPassword/translations/translation_pl.qm
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = qMasterPassword;
+      version = "v${version}";
+    };
+  };
+
   meta = with lib; {
     description = "Stateless Master Password Manager";
     longDescription = ''

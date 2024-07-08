From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mydumper: add version tests
Date: Mon, 08 Jul 2024 15:40:41 +0000
Message-ID: <325566.patch.963a14beaf32@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566/commits/963a14beaf3248297ad085035d6e223add6c1af7
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index a3810f392886..a6a1370646ca 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -4,7 +4,7 @@
 , libsysprof-capture, libmysqlclient, libressl
 , zlib, zstd
 , libselinux, libsepol
-, nix-update-script
+, nix-update-script, testers, versionCheckHook, mydumper
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +24,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config sphinx python3Packages.furo ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   buildInputs = [
     glib pcre pcre2 util-linux
     libmysqlclient libressl libsysprof-capture
@@ -62,6 +65,13 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = nix-update-script { };
 
+  # mydumper --version is checked in `versionCheckHook`
+  passthru.tests = testers.testVersion {
+    package = mydumper;
+    command = "myloader --version";
+    version = "myloader v${version}";
+  };
+
   meta = with lib; {
     description = "High-performance MySQL backup tool";
     homepage = "https://github.com/mydumper/mydumper";

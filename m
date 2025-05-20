From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdd: 1.6 -> 1.7
Date: Tue, 20 May 2025 22:54:47 +0000
Message-ID: <409222.patch.cf75508bb1c0@nixpkgs.nixlore.dev>
In-Reply-To: <409222@nixpkgs.nixlore.dev>
References: <409222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409222/commits/cf75508bb1c0b5dde221f7f52668bc421ea4f538
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pdd/default.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/pdd/default.nix b/pkgs/tools/misc/pdd/default.nix
index 6946aa3728a4..433d28c19b0b 100644
--- a/pkgs/tools/misc/pdd/default.nix
+++ b/pkgs/tools/misc/pdd/default.nix
@@ -1,28 +1,37 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonApplication,
+  fetchFromGitHub,
   python-dateutil,
 }:
 
 buildPythonApplication rec {
   pname = "pdd";
-  version = "1.6";
+  version = "1.7";
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "pdd";
     tag = "v${version}";
-    sha256 = "sha256-Z+jUFu4VvrgWUtkXMkjspcRJ/JG81X9gc2tnDoCdrsk=";
+    hash = "sha256-jQCjqQxvJU2oYLSWpFriJIfD0EbqBx59AvRX77pX0Cg=";
   };
 
-  format = "other";
+  postPatch = ''
+    patchShebangs auto-completion/zsh/zsh_completion.py
+  '';
+
+  preInstall = ''
+    mkdir -p $out/share/bash-completion/compilations
+    mkdir -p $out/share/zsh/site-functions
+    mkdir -p $out/share/fish/vendor_completions.d
+  '';
 
-  propagatedBuildInputs = [ python-dateutil ];
+  dependencies = [ python-dateutil ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/jarun/pdd";
     description = "Tiny date, time diff calculator";
     longDescription = ''
@@ -34,7 +43,7 @@ buildPythonApplication rec {
       timezone.
     '';
     maintainers = [ ];
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "pdd";
   };
 }

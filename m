From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/55] selinux-sandbox: remove 'with lib;'
Date: Tue, 13 Aug 2024 20:27:05 +0000
Message-ID: <334470.patch.427d8d38d1e9@nixpkgs.nixlore.dev>
In-Reply-To: <334470@nixpkgs.nixlore.dev>
References: <334470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334470/commits/427d8d38d1e9e1338db6e88d1bdb27b4350b6383
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/selinux-sandbox/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/selinux-sandbox/default.nix b/pkgs/os-specific/linux/selinux-sandbox/default.nix
index 0b4f0a203b81..cbddfc3ec50a 100644
--- a/pkgs/os-specific/linux/selinux-sandbox/default.nix
+++ b/pkgs/os-specific/linux/selinux-sandbox/default.nix
@@ -4,7 +4,6 @@
 
 # this is python3 only as it depends on selinux-python
 
-with lib;
 with python3.pkgs;
 
 stdenv.mkDerivation rec {
@@ -51,7 +50,7 @@ stdenv.mkDerivation rec {
     wrapPythonPrograms
   '';
 
-  meta = {
+  meta = with lib; {
     description = "SELinux sandbox utility";
     license = licenses.gpl2Only;
     homepage = "https://selinuxproject.org";

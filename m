From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron-cash: 4.3.1 -> 4.4.1
Date: Thu, 03 Oct 2024 02:36:31 +0000
Message-ID: <346047.patch.bf10831b0e0e@nixpkgs.nixlore.dev>
In-Reply-To: <346047@nixpkgs.nixlore.dev>
References: <346047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346047/commits/bf10831b0e0e9ac4e874cabb2b458deabc0bec7a
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electron-cash/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
index e9854ac3ef94..3d05b5b2b96e 100644
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ b/pkgs/applications/misc/electron-cash/default.nix
@@ -3,20 +3,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "electron-cash";
-  version = "4.3.1";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "Electron-Cash";
     repo = "Electron-Cash";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-xOyj5XerOwgfvI0qj7+7oshDvd18h5IeZvcJTis8nWo=";
+    sha256 = "sha256-4cKlDJRFHt+FQ1ycO1Jz/stdhj9omiLu2G2vk7WmsIc=";
   };
 
   build-system = with python3Packages; [
     cython
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     # requirements
     pyaes
     ecdsa
@@ -54,9 +54,6 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [ ] ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
 
   postPatch = ''
-    substituteInPlace contrib/requirements/requirements.txt \
-      --replace "qdarkstyle==2.6.8" "qdarkstyle<3"
-
     substituteInPlace setup.py \
       --replace "(share_dir" "(\"share\""
   '';

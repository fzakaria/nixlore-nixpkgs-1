From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: fix cross build, fix meta.description
Date: Sat, 29 Mar 2025 12:36:33 +0000
Message-ID: <394306.patch.3c42acdda2a1@nixpkgs.nixlore.dev>
In-Reply-To: <394306@nixpkgs.nixlore.dev>
References: <394306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394306/commits/3c42acdda2a172e4745cd28d2834ec7480283797
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 502bb77dbbbb..fc426ced79a3 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -9,7 +9,6 @@
   boringssl,
   libiconv,
   SystemConfiguration,
-  patchelf,
   gcc-unwrapped,
   python,
   fetchpatch,
@@ -87,7 +86,7 @@ buildPythonPackage rec {
 
   # TODO: Can we improve this?
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    ${lib.getExe patchelf} --add-rpath ${lib.getLib gcc-unwrapped.lib} --add-needed libstdc++.so.6 $out/${python.sitePackages}/primp/primp.abi3.so
+    patchelf --add-rpath ${lib.getLib gcc-unwrapped.lib} --add-needed libstdc++.so.6 $out/${python.sitePackages}/primp/primp.abi3.so
   '';
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -109,7 +108,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/deedy5/primp/releases/tag/${version}";
-    description = "PRIMP (Python Requests IMPersonate). The fastest python HTTP client that can impersonate web browsers.";
+    description = "Python Requests IMPersonate, the fastest Python HTTP client that can impersonate web browsers";
     homepage = "https://github.com/deedy5/primp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];

From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.about-time: move LICENSE to $out/share/doc/ folder
Date: Sat, 12 Apr 2025 13:34:25 +0000
Message-ID: <398140.patch.76c72040cf52@nixpkgs.nixlore.dev>
In-Reply-To: <398140@nixpkgs.nixlore.dev>
References: <398140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398140/commits/76c72040cf522edb486d35e59ce39e280369d91d
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/about-time/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/about-time/default.nix b/pkgs/development/python-modules/about-time/default.nix
index 24d92ea3b685..02f1ca4f917d 100644
--- a/pkgs/development/python-modules/about-time/default.nix
+++ b/pkgs/development/python-modules/about-time/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "about_time" ];
 
+  postInstall = ''
+    mkdir -p $out/share/doc/python${python.pythonVersion}-$pname-$version/
+    mv $out/LICENSE $out/share/doc/python${python.pythonVersion}-$pname-$version/
+  '';
+
   meta = with lib; {
     description = "Cool helper for tracking time and throughput of code blocks, with beautiful human friendly renditions";
     homepage = "https://github.com/rsalmei/about-time";

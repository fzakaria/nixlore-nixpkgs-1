From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ducc0: make sources includeable
Date: Sun, 02 Mar 2025 19:34:18 +0000
Message-ID: <386456.patch.1b3df7f93b74@nixpkgs.nixlore.dev>
In-Reply-To: <386456@nixpkgs.nixlore.dev>
References: <386456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386456/commits/1b3df7f93b748e3b50801c2d450ccabec23a26c1
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ducc0/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
index 7965b3346cdb..02d4dd960128 100644
--- a/pkgs/development/python-modules/ducc0/default.nix
+++ b/pkgs/development/python-modules/ducc0/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "python/test" ];
   pythonImportsCheck = [ "ducc0" ];
 
+  postInstall = ''
+    mkdir -p $out/include
+    cp -r ${src}/src/ducc0 $out/include
+  '';
+
   DUCC0_OPTIMIZATION = "portable-strip";
 
   meta = with lib; {

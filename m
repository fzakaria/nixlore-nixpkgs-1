From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ducc0: make sources includeable
Date: Tue, 11 Mar 2025 09:55:03 +0000
Message-ID: <388941.patch.85fd39f6e099@nixpkgs.nixlore.dev>
In-Reply-To: <388941@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941/commits/85fd39f6e099d26d280be153a03c1cd6fb030ecf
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

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.seccomp: add imports check
Date: Mon, 27 Jan 2025 07:08:08 +0000
Message-ID: <377221.patch.4f3317d251b8@nixpkgs.nixlore.dev>
In-Reply-To: <377221@nixpkgs.nixlore.dev>
References: <377221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377221/commits/4f3317d251b854d9c88d2a9d7d0ad1bbdbe12f42
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seccomp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/seccomp/default.nix b/pkgs/development/python-modules/seccomp/default.nix
index 2e8830277b94..4e217dab7f8b 100644
--- a/pkgs/development/python-modules/seccomp/default.nix
+++ b/pkgs/development/python-modules/seccomp/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
                 'libraries=["seccomp"]'
   '';
 
+  pythonImportsCheck = [ "seccomp" ];
+
   meta = with lib; {
     description = "Python bindings for libseccomp";
     license = with licenses; [ lgpl21 ];

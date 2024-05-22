From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gssapi: disable tests on darwin
Date: Wed, 22 May 2024 12:35:55 +0000
Message-ID: <313666.patch.09c7cd1ba66d@nixpkgs.nixlore.dev>
In-Reply-To: <313666@nixpkgs.nixlore.dev>
References: <313666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313666/commits/09c7cd1ba66dcea35344e752100eb00d3211141c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gssapi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index 90d8b4810d43..76a5a1f0bafd 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -58,6 +58,9 @@ buildPythonPackage rec {
     GSS
   ];
 
+  # k5test is marked as broken on darwin
+  doCheck = !stdenv.isDarwin;
+
   nativeCheckInputs = [
     k5test
     parameterized

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gssapi: disable tests on darwin
Date: Thu, 30 May 2024 11:44:12 +0000
Message-ID: <315863.patch.f546ccd2b574@nixpkgs.nixlore.dev>
In-Reply-To: <315863@nixpkgs.nixlore.dev>
References: <315863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315863/commits/f546ccd2b574fc9a7275b0d3b6a2325a3707f9a9
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09c7cd1ba66dcea35344e752100eb00d3211141c)
---
 pkgs/development/python-modules/gssapi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index ab8ea417d800..44a7b87ec7c3 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ GSS ];
 
+  # k5test is marked as broken on darwin
+  doCheck = !stdenv.isDarwin;
+
   nativeCheckInputs = [
     k5test
     parameterized

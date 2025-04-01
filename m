From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] itstool: add versionCheckHook
Date: Tue, 01 Apr 2025 11:25:19 +0000
Message-ID: <395150.patch.f0a2fe518f04@nixpkgs.nixlore.dev>
In-Reply-To: <395150@nixpkgs.nixlore.dev>
References: <395150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395150/commits/f0a2fe518f04d724732bc49004dc41b034a975e4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itstool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
index 2dcb01182a67..78c196c15f3c 100644
--- a/pkgs/by-name/it/itstool/package.nix
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   python3,
   autoreconfHook,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -49,6 +50,9 @@ stdenv.mkDerivation rec {
     wrapPythonPrograms
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://itstool.org/";
     description = "XML to PO and back again";

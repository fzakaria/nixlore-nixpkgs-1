From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] u-config: install man page
Date: Sun, 06 Apr 2025 18:23:14 +0000
Message-ID: <396618.patch.361371648606@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/36137164860690e14755ddcd4e3079578b60e5ef
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 7efd4c79fb60..504ee171ca2a 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -76,6 +76,11 @@ stdenv.mkDerivation (
     pname = "u-config";
     version = "0.33.3";
 
+    outputs = [
+      "out"
+      "man"
+    ];
+
     # fetch using fetchurl to permit use during bootstrap
     src = fetchurl {
       url = "https://github.com/skeeto/u-config/releases/download/v${finalAttrs.version}/u-config-${finalAttrs.version}.tar.gz";
@@ -123,6 +128,7 @@ stdenv.mkDerivation (
       runHook preInstall
 
       installBin ${binary}
+      installManPage u-config.1
 
       runHook postInstall
     '';

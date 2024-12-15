From: "George Macon" <george@themacons.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cwtch: 0.1.3 -> 0.1.5
Date: Sun, 15 Dec 2024 20:41:22 +0000
Message-ID: <365434.patch.2cf1cfd34d9b@nixpkgs.nixlore.dev>
In-Reply-To: <365434@nixpkgs.nixlore.dev>
References: <365434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365434/commits/2cf1cfd34d9b5db8c477c84a608354606f31fad9
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
index bd0b0d836b48..438d46da41f3 100644
--- a/pkgs/by-name/cw/cwtch/package.nix
+++ b/pkgs/by-name/cw/cwtch/package.nix
@@ -5,15 +5,15 @@
 }:
 buildGoModule rec {
   pname = "libcwtch";
-  version = "0.1.3";
+  version = "0.1.5";
   # This Gitea instance has archive downloads disabled, so: fetchgit
   src = fetchgit {
     url = "https://git.openprivacy.ca/cwtch.im/autobindings.git";
     rev = "v${version}";
-    hash = "sha256-Gp6JnyjKChB7w0fUHkreu81QRXQ3YdMb2ReD/VCkVOE=";
+    hash = "sha256-SeMpL/ncDh4DgYYeikHiwRIF/RKsrOhRzPAePXglvqM=";
   };
 
-  vendorHash = "sha256-UgG/yjupUFrfjPZ4E+OM1VsWi9MuMuHxcZ4yvz+q/Y0=";
+  vendorHash = "sha256-ZgysF9ZYbuUdaxUiNAJ44JAeFKjBpOQ1DMXhO2RV7zc=";
   overrideModAttrs = (
     old: {
       preBuild = ''
@@ -30,14 +30,15 @@ buildGoModule rec {
 
   buildPhase = ''
     runHook preBuild
-    make linux
+    make libCwtch.so
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
     install -D build/linux/libCwtch.h -t $out/include
-    install -D build/linux/libCwtch.*.so $out/lib/libCwtch.so
+    # * will match either "amd64" or "arm64" depending on the platform.
+    install -D build/linux/*/libCwtch.so $out/lib/libCwtch.so
     runHook postInstall
   '';
 

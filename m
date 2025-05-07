From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stubby: fix eval
Date: Wed, 07 May 2025 18:49:22 +0000
Message-ID: <405018.patch.0410d56869d0@nixpkgs.nixlore.dev>
In-Reply-To: <405018@nixpkgs.nixlore.dev>
References: <405018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405018/commits/0410d56869d0c850f89f15b96a4647cd944a4e78
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stubby/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/stubby/package.nix b/pkgs/by-name/st/stubby/package.nix
index 42aab6d58a49..46223ef5be4f 100644
--- a/pkgs/by-name/st/stubby/package.nix
+++ b/pkgs/by-name/st/stubby/package.nix
@@ -5,13 +5,11 @@
   lib,
   stdenv,
   cmake,
-  darwin,
   getdns,
   libyaml,
   openssl,
   systemd,
   yq,
-  stubby,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,14 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     yq
   ];
 
-  buildInputs =
-    [
-      getdns
-      libyaml
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.Security ];
+  buildInputs = [
+    getdns
+    libyaml
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ];
 
   postInstall = ''
     rm -r $out/share/doc
@@ -47,7 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
       > $stubbyExampleJson
   '';
 
-  passthru.settingsExample = builtins.fromJSON (builtins.readFile stubby.stubbyExampleJson);
+  passthru.settingsExample = builtins.fromJSON (
+    builtins.readFile finalAttrs.finalPackage.stubbyExampleJson
+  );
 
   meta = getdns.meta // {
     description = "Local DNS Privacy stub resolver (using DNS-over-TLS)";

From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tailscale: add lsof dependency on darwin
Date: Tue, 04 Mar 2025 21:35:13 +0000
Message-ID: <387109.patch.aed656d7f9e9@nixpkgs.nixlore.dev>
In-Reply-To: <387109@nixpkgs.nixlore.dev>
References: <387109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387109/commits/aed656d7f9e96e260fa3a5eb9c4f7aac44f71091
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b2abf40c55821bada2664aff7474a77812a9bce)
---
 pkgs/by-name/ta/tailscale/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index a09dfaa77c41..7a388ee19e9a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -12,6 +12,7 @@
   getent,
   iproute2,
   iptables,
+  lsof,
   shadow,
   procps,
   # runtime tooling - darwin
@@ -51,7 +52,8 @@ buildGoModule {
 
   vendorHash = "sha256-81UOjoC5GJqhNs4vWcQ2/B9FMaDWtl0rbuFXmxbu5dI=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ] ++ [
+  nativeBuildInputs = [
+    makeWrapper
     installShellFiles
   ];
 
@@ -138,6 +140,16 @@ buildGoModule {
       ln -s $out/bin/tailscaled $out/bin/tailscale
       moveToOutput "bin/derper" "$derper"
     ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapProgram $out/bin/tailscaled \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            # Uses lsof only on macOS to detect socket location
+            # See tailscale safesocket_darwin.go
+            lsof
+          ]
+        }
+    ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       wrapProgram $out/bin/tailscaled \
         --prefix PATH : ${

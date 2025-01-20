From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: add lsof dependency on darwin
Date: Mon, 20 Jan 2025 23:30:00 +0000
Message-ID: <375407.patch.4b2abf40c558@nixpkgs.nixlore.dev>
In-Reply-To: <375407@nixpkgs.nixlore.dev>
References: <375407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375407/commits/4b2abf40c55821bada2664aff7474a77812a9bce
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 4b479bf170f3..23babd4dc6c1 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -8,6 +8,7 @@
   getent,
   iproute2,
   iptables,
+  lsof,
   shadow,
   procps,
   nixosTests,
@@ -45,7 +46,8 @@ buildGo123Module {
 
   vendorHash = "sha256-0VB7q9HKd5/QKaWBMpCYycRRiNTWCEjUMc3g3z6agc8=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ] ++ [
+  nativeBuildInputs = [
+    makeWrapper
     installShellFiles
   ];
 
@@ -77,6 +79,16 @@ buildGo123Module {
       moveToOutput "bin/derper" "$derper"
       moveToOutput "bin/derpprobe" "$derper"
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

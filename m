From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: build derpprobe
Date: Fri, 13 Dec 2024 13:14:04 +0000
Message-ID: <364918.patch.a64b0895ebcf@nixpkgs.nixlore.dev>
In-Reply-To: <364918@nixpkgs.nixlore.dev>
References: <364918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364918/commits/a64b0895ebcf0ee7f3d45d45616f0e789c807ef2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for debugging custom derp servers.
---
 pkgs/by-name/ta/tailscale/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index db6b7cd6c25a..e93eecbfcfcb 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -53,6 +53,7 @@ buildGo123Module {
 
   subPackages = [
     "cmd/derper"
+    "cmd/derpprobe"
     "cmd/tailscaled"
   ];
 
@@ -73,6 +74,7 @@ buildGo123Module {
     ''
       ln -s $out/bin/tailscaled $out/bin/tailscale
       moveToOutput "bin/derper" "$derper"
+      moveToOutput "bin/derpprobe" "$derper"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       wrapProgram $out/bin/tailscaled \

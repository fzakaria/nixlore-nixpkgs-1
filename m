From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.opensnitch-ebpf: remove linux.dev references
Date: Wed, 19 Mar 2025 18:33:17 +0000
Message-ID: <391352.patch.526fe2144788@nixpkgs.nixlore.dev>
In-Reply-To: <391352@nixpkgs.nixlore.dev>
References: <391352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391352/commits/526fe21447883e9b6d9b531d9c057be69e3a1a60
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/opensnitch-ebpf/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
index 1c3fd836d813..9f89e2d7abd1 100644
--- a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
+++ b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
@@ -43,12 +43,21 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     for file in opensnitch*.o; do
       install -Dm644 "$file" "$out/etc/opensnitchd/$file"
     done
+
     runHook postInstall
   '';
 
+  postFixup = ''
+    # reduces closure size significantly (fixes https://github.com/NixOS/nixpkgs/issues/391351)
+    for file in $out/etc/opensnitchd/*.o; do
+      llvm-strip $file
+    done
+  '';
+
   meta = with lib; {
     description = "eBPF process monitor module for OpenSnitch";
     homepage = "https://github.com/evilsocket/opensnitch";

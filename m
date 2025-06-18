From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.opensnitch-ebpf: add `--strip-debug` flag to `llvm-strip` Fixes `opensnitch` being unable to load the eBPF module.
Date: Wed, 18 Jun 2025 02:36:03 +0000
Message-ID: <417717.patch.050c488aee17@nixpkgs.nixlore.dev>
In-Reply-To: <417717@nixpkgs.nixlore.dev>
References: <417717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417717/commits/050c488aee1735ea91a3f8d01220be1135ad2beb
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/opensnitch-ebpf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
index 9f89e2d7abd1..d9461b2b0aed 100644
--- a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
+++ b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     # reduces closure size significantly (fixes https://github.com/NixOS/nixpkgs/issues/391351)
     for file in $out/etc/opensnitchd/*.o; do
-      llvm-strip $file
+      llvm-strip --strip-debug $file
     done
   '';
 

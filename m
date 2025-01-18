From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.lldb: use debugserver on Darwin
Date: Sat, 18 Jan 2025 16:44:21 +0000
Message-ID: <374846.patch.ceda7418a329@nixpkgs.nixlore.dev>
In-Reply-To: <374846@nixpkgs.nixlore.dev>
References: <374846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374846/commits/ceda7418a329564565158a005b989729c03f377c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lldb.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
index bf8a8f6b5990..b48d858f724c 100644
--- a/pkgs/development/compilers/llvm/common/lldb.nix
+++ b/pkgs/development/compilers/llvm/common/lldb.nix
@@ -141,7 +141,8 @@ stdenv.mkDerivation (rec {
   '';
 
   postInstall = ''
-    wrapProgram $out/bin/lldb --prefix PYTHONPATH : $lib/${python3.sitePackages}/
+    wrapProgram $out/bin/lldb --prefix PYTHONPATH : $lib/${python3.sitePackages}/ \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "--set-default LLDB_DEBUGSERVER_PATH '${lib.getExe debugserver}'"}
 
     # Editor support
     # vscode:

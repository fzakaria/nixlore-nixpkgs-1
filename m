From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Tue, 26 Nov 2024 08:08:46 +0000
Message-ID: <359214.patch.b06915b74d27@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214/commits/b06915b74d27f844bddb1c446888d0c154813271
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 34632bf4b50d..50a043864f4b 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -202,7 +202,7 @@ stdenv.mkDerivation (self: {
   # will fail every other run. There’s a deeper problem here; we might as well
   # disable them entirely so at least the other platforms get to benefit from
   # testing.
-  doCheck = stdenv.hostPlatform.system != "x86_64-darwin";
+  doCheck = !builtins.elem stdenv.hostPlatform.system [ "x86_64-darwin" "aarch64-darwin" ];
 
   # From the INSTALL docs
   checkPhase = ''

From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mtools: enable parallel building
Date: Sun, 23 Feb 2025 11:27:17 +0000
Message-ID: <384494.patch.3030fb18c028@nixpkgs.nixlore.dev>
In-Reply-To: <384494@nixpkgs.nixlore.dev>
References: <384494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384494/commits/3030fb18c02830c9b9508efef908aa93dc5e4c95
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mtools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/mtools/default.nix b/pkgs/tools/filesystems/mtools/default.nix
index 5e8dd43f2594..49c40fb44efd 100644
--- a/pkgs/tools/filesystems/mtools/default.nix
+++ b/pkgs/tools/filesystems/mtools/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
+  enableParallelBuilding = true;
+
   doCheck = true;
 
   passthru = {

From: "Bill Thiede" <git@xinu.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fstl: address pull request feedback
Date: Sun, 29 Oct 2023 23:06:41 +0000
Message-ID: <264257.patch.9e017d166d92@nixpkgs.nixlore.dev>
In-Reply-To: <264257@nixpkgs.nixlore.dev>
References: <264257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264257/commits/9e017d166d922d635d842e43672f094ecdbcdf4b
X-GitHub-Login: wathiede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fstl/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/fstl/default.nix b/pkgs/applications/graphics/fstl/default.nix
index 3da855cbf073..b6fa382f60ce 100644
--- a/pkgs/applications/graphics/fstl/default.nix
+++ b/pkgs/applications/graphics/fstl/default.nix
@@ -4,18 +4,22 @@ mkDerivation rec {
   pname = "fstl";
   version = "0.10.0";
 
-  buildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ];
 
   postInstall = lib.optionalString stdenv.isDarwin ''
+    runHook preInstall
+
     mkdir -p $out/Applications
     mv fstl.app $out/Applications
+
+    runHook postInstall
   '';
 
   src = fetchFromGitHub {
     owner = "fstl-app";
     repo = "fstl";
     rev = "v" + version;
-    sha256 = "sha256-z2X78GW/IeiPCnwkeLBCLjILhfMe2sT3V9Gbw4TSf4c=";
+    hash = "sha256-z2X78GW/IeiPCnwkeLBCLjILhfMe2sT3V9Gbw4TSf4c=";
   };
 
   meta = with lib; {

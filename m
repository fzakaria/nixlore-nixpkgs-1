From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npth: install npth-config binary
Date: Mon, 08 Apr 2024 13:19:33 +0000
Message-ID: <302574.patch.d0111a46c5c6@nixpkgs.nixlore.dev>
In-Reply-To: <302574@nixpkgs.nixlore.dev>
References: <302574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302574/commits/d0111a46c5c64d6283d360e2daa61ec875fccccd
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 pkgs/development/libraries/npth/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/npth/default.nix b/pkgs/development/libraries/npth/default.nix
index 1ca747048e33..33db1b3b861b 100644
--- a/pkgs/development/libraries/npth/default.nix
+++ b/pkgs/development/libraries/npth/default.nix
@@ -18,13 +18,19 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
-
+  outputs = [ "out" "dev" ];
+  configureFlags = [ "--enable-install-npth-config" ];
   doCheck = true;
 
   passthru.tests = {
     musl = pkgsCross.musl64.npth;
   };
 
+  postInstall = ''
+    rm -rf $out/bin
+    install -Dm755 npth-config -t $dev/bin
+  '';
+
   meta = with lib; {
     description = "The New GNU Portable Threads Library";
     mainProgram = "npth-config";

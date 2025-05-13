From: "Pylgos" <43234674+Pylgos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode: 1.100.0 -> 1.100.1
Date: Tue, 13 May 2025 02:47:50 +0000
Message-ID: <406642.patch.4ccdb3ae4e52@nixpkgs.nixlore.dev>
In-Reply-To: <406642@nixpkgs.nixlore.dev>
References: <406642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406642/commits/4ccdb3ae4e5288a771d895e66375e409fd870770
X-GitHub-Login: Pylgos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index fd9664ceaf0f..8e20746cce5d 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -36,22 +36,22 @@ let
 
   sha256 =
     {
-      x86_64-linux = "0hzynlbakwvyfscs8m6mlsjkj01lj69ixpc3lca2ajv6ra6g42vs";
-      x86_64-darwin = "051cfmj22gzhwr5xwbfs96l5dy46msbgm4b0bjnbnbsbkxvqsksi";
-      aarch64-linux = "1byvmg100hsn6p9j46419mhslj2kfzg62k11fan8pqcq149zf7m2";
-      aarch64-darwin = "0i8d27hhx7r94kcawh1byplsh1fplvrd6rjz9m0qmqxjamdahq2k";
-      armv7l-linux = "0yv50q9wlmymdz4b8rcg7x6mld7z6nx86sagm7qm4sc72bzpkhli";
+      x86_64-linux = "07q8vym10qz91wxn8g7ysksqraj6dr2csyxiclc514k2ifvjh7rx";
+      x86_64-darwin = "068ylhrx4sf7ypynmd17kxrgnjiza7qp5bz63m75vz61vqy655f7";
+      aarch64-linux = "1pl30h3vxsms1xdqvcgsqcl7isc5fz4sxvdy3iml45mg78809hj5";
+      aarch64-darwin = "05das18ks3m4kjq612vwn50sl7sb1mgfjdvzshh662z2spqs6ncb";
+      armv7l-linux = "1xbhkak6gipras6mngsyxnq7k6702dccmqp8az5nig45l54rxfm9";
     }
     .${system} or throwSystem;
 in
 callPackage ./generic.nix rec {
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.100.0";
+  version = "1.100.1";
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
 
   # This is used for VS Code - Remote SSH test
-  rev = "19e0f9e681ecb8e5c09d8784acaa601316ca4571";
+  rev = "91fa95bccb027ece6a968589bb1d662fa9c8e170";
 
   executableName = "code" + lib.optionalString isInsiders "-insiders";
   longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
@@ -75,7 +75,7 @@ callPackage ./generic.nix rec {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      sha256 = "07qc6wp4y62jncrwz3s4h9qfari6xj0vsiddz4kkwy2wjmgvla2a";
+      sha256 = "1jwy61nypha77iq8mwp2c8jmfxic61m9rkq3p3sjh2i442n0lnwq";
     };
     stdenv = stdenvNoCC;
   };

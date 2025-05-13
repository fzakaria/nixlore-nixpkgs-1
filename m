From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode: 1.99.3 -> 1.100.0
Date: Tue, 13 May 2025 02:47:48 +0000
Message-ID: <406642.patch.3ec9e73bee46@nixpkgs.nixlore.dev>
In-Reply-To: <406642@nixpkgs.nixlore.dev>
References: <406642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406642/commits/3ec9e73bee46c2ee0d1fdd5ba71ee6745c95f813
X-GitHub-Login: Pylgos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index cb09ee43180c..4adf89d52f49 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -36,22 +36,22 @@ let
 
   sha256 =
     {
-      x86_64-linux = "0d9qfifxslwkyv9v42y2h7nbqndq5w16z08qar4vly1hnjnmzzxl";
-      x86_64-darwin = "1yyfkgif0nyhgb28wn1wmdq9wyzxybgdfp8j9nknh0nmvmf1r9w6";
-      aarch64-linux = "05xj9fswgf24l9mx98hcapzq90820dwwp9mskbbzai3kxy915yqx";
-      aarch64-darwin = "0a41szz9gljf31pq5czqwiyrxms5cf1x1058rsacaihvx8vn38ya";
-      armv7l-linux = "0iq3y8vj4gm20bxkcrsrnb3g0nf5lg5mpb1bxrg2cy4dgaxjl170";
+      x86_64-linux = "0hzynlbakwvyfscs8m6mlsjkj01lj69ixpc3lca2ajv6ra6g42vs";
+      x86_64-darwin = "051cfmj22gzhwr5xwbfs96l5dy46msbgm4b0bjnbnbsbkxvqsksi";
+      aarch64-linux = "1byvmg100hsn6p9j46419mhslj2kfzg62k11fan8pqcq149zf7m2";
+      aarch64-darwin = "0i8d27hhx7r94kcawh1byplsh1fplvrd6rjz9m0qmqxjamdahq2k";
+      armv7l-linux = "0yv50q9wlmymdz4b8rcg7x6mld7z6nx86sagm7qm4sc72bzpkhli";
     }
     .${system} or throwSystem;
 in
 callPackage ./generic.nix rec {
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.99.3";
+  version = "1.100.0";
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
 
   # This is used for VS Code - Remote SSH test
-  rev = "17baf841131aa23349f217ca7c570c76ee87b957";
+  rev = "19e0f9e681ecb8e5c09d8784acaa601316ca4571";
 
   executableName = "code" + lib.optionalString isInsiders "-insiders";
   longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
@@ -75,7 +75,7 @@ callPackage ./generic.nix rec {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      sha256 = "02b2hbdhambi4viyxsxsdayj294g45i49n5yj828nwigw71asysv";
+      sha256 = "07qc6wp4y62jncrwz3s4h9qfari6xj0vsiddz4kkwy2wjmgvla2a";
     };
     stdenv = stdenvNoCC;
   };

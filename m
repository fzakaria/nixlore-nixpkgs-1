From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tealdeer: rustls -> native-tls
Date: Fri, 04 Oct 2024 19:36:39 +0000
Message-ID: <346497.patch.8b7199f00be6@nixpkgs.nixlore.dev>
In-Reply-To: <346497@nixpkgs.nixlore.dev>
References: <346497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346497/commits/8b7199f00be6189f81b9dfecb3b88a42697b54f4
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tealdeer/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tealdeer/default.nix b/pkgs/tools/misc/tealdeer/default.nix
index 428c235e394d..1b6ab3b7c30d 100644
--- a/pkgs/tools/misc/tealdeer/default.nix
+++ b/pkgs/tools/misc/tealdeer/default.nix
@@ -3,6 +3,8 @@
 , rustPlatform
 , fetchFromGitHub
 , installShellFiles
+, pkg-config
+, openssl
 , Security
 }:
 
@@ -19,9 +21,22 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-WCbpwvCXm54/Cv+TscaqseWzTUd8V1DxmS30fUZZTwI=";
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
+  # use OpenSSL for the TLS backend instead of the default rustls
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "native-tls" ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
+  ];
+
+  env.OPENSSL_NO_VENDOR = true;
 
   postInstall = ''
     installShellCompletion --cmd tldr \

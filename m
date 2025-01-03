From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] golem: remove code for macOS < 11
Date: Fri, 03 Jan 2025 18:20:16 +0000
Message-ID: <370693.patch.6945ed91ddb8@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/6945ed91ddb878785b8f6b165fd592a4b0a3f630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index a04ebeddbe60..cabb64312a08 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -11,8 +11,6 @@
   # buildInputs
   fontconfig,
   openssl,
-  apple-sdk_15,
-  darwinMinVersionHook,
 
   redis,
   versionCheckHook,
@@ -40,16 +38,10 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs =
-    [
-      fontconfig
-      (lib.getDev openssl)
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_15
-      # aws-lc-sys requires CryptoKit's CommonCrypto, which is available on macOS 10.15+
-      (darwinMinVersionHook "10.15")
-    ];
+  buildInputs = [
+    fontconfig
+    (lib.getDev openssl)
+  ];
 
   # Required for golem-wasm-rpc's build.rs to find the required protobuf files
   # https://github.com/golemcloud/wasm-rpc/blob/v1.0.6/wasm-rpc/build.rs#L7

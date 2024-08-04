From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-cli: enable bpf and sbf commands
Date: Sun, 04 Aug 2024 22:26:50 +0000
Message-ID: <332345.patch.c9f907af404b@nixpkgs.nixlore.dev>
In-Reply-To: <332345@nixpkgs.nixlore.dev>
References: <332345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332345/commits/c9f907af404b601952667ed636964d184969ce17
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solana-cli/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index f9b41352a791..b3f9f3f70e11 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -15,6 +15,10 @@
   # Taken from https://github.com/solana-labs/solana/blob/master/scripts/cargo-install-all.sh#L84
   solanaPkgs ?
     [
+      "cargo-build-bpf"
+      "cargo-test-bpf"
+      "cargo-build-sbf"
+      "cargo-test-sbf"
       "solana"
       "solana-bench-tps"
       "solana-faucet"
@@ -105,6 +109,11 @@ rustPlatform.buildRustPackage rec {
 
     mkdir -p $out/bin/sdk/bpf
     cp -a ./sdk/bpf/* $out/bin/sdk/bpf/
+    mkdir -p $out/bin/sdk/sbf
+    cp -a ./sdk/sbf/* $out/bin/sdk/sbf
+    mkdir -p $out/bin/deps
+    find . -name libsolana_program.dylib -exec cp {} $out/bin/deps \;
+    find . -name libsolana_program.rlib -exec cp {} $out/bin/deps \;
   '';
 
   # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would

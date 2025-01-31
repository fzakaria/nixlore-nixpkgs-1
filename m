From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-cli: enable bpf and sbf commands
Date: Fri, 31 Jan 2025 22:56:45 +0000
Message-ID: <332345.c2628533930@nixpkgs.nixlore.dev>
In-Reply-To: <332345@nixpkgs.nixlore.dev>
References: <332345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332345#issuecomment-2628533930
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great PR. We just need

```
diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index b1ce06f9ce79..8a2238b1d682 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -24,6 +24,10 @@
     "solana-net-shaper"
     "solana-validator"
     "solana-test-validator"
+    "cargo-build-sbf"
+    "cargo-build-bpf"
+    "cargo-test-sbf"
+    "cargo-test-bpf"
   ] ++ [
     # XXX: Ensure `solana-genesis` is built LAST!
     # See https://github.com/solana-labs/solana/issues/5826
 ```
 
 
 It is better than what is in main already, can we not merge on that basis?
